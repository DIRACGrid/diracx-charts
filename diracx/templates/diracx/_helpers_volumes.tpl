{{/*
Common volumes and volumeMounts shared by all diracx workloads (deployment,
cli, task worker/scheduler, init jobs and cronjobs).

Both helpers take the same parameters, so that a workload passes one dict to
both and every mount always has its volume:

  {{- $volumes := dict "root" . "csStore" true "coverage" true }}
  volumes: {{ include "diracx.commonVolumes" $volumes | nindent 8 }}
  volumeMounts: {{ include "diracx.commonVolumeMounts" $volumes | nindent 12 }}

Parameters (passed as a dict):
  root:     the root template context
  csStore:  mount /cs_store from cs-store-mount
  jwks:     mount /keystore from jwks-mount
  ca:       mount /ca from ca-mount (diracx-cli)
  coverage: allow the coverage mounts when developer.enableCoverage is set

The output is a YAML list, to be piped into nindent.
*/}}
{{- define "diracx.commonVolumes" -}}
{{- include "diracx.commonVolumes.entries" . | trim -}}
{{- end -}}

{{/* Each entry starts with a newline; the trim above strips the first one. */}}
{{- define "diracx.commonVolumes.entries" -}}
{{- $dev := .root.Values.developer -}}
{{- with .root.Values.global.extraVolumes }}
{{ toYaml . }}
{{- end }}
{{- if .csStore }}
- name: cs-store-mount
  persistentVolumeClaim:
    claimName: pvc-cs-store
{{- end }}
{{- if .jwks }}
- name: jwks-mount
  secret:
    secretName: diracx-jwks
    items:
    - key: jwks.json
      path: jwks.json
{{- end }}
{{- if .ca }}
- name: ca-mount
  secret:
    secretName: root-secret
    items:
    - key: tls.crt
      path: demo-ca.pem
{{- end }}
- name: container-entrypoint
  configMap:
    name: diracx-container-entrypoint
{{- if and .coverage $dev.enabled $dev.enableCoverage }}
- name: coverage-data
  persistentVolumeClaim:
    claimName: pvc-coverage
{{- end }}
{{- if and $dev.enabled $dev.mountedPythonModulesToInstall }}
- name: diracx-code-mount
  persistentVolumeClaim:
    claimName: pvc-diracx-code
{{- range $module := $dev.mountedPythonModulesToInstall }}
- name: {{ base $module | lower }}-editable-install
  emptyDir:
    sizeLimit: 5Mi
{{- end }}
{{- end }}
{{- end -}}

{{- define "diracx.commonVolumeMounts" -}}
{{- include "diracx.commonVolumeMounts.entries" . | trim -}}
{{- end -}}

{{/* Each entry starts with a newline; the trim above strips the first one. */}}
{{- define "diracx.commonVolumeMounts.entries" -}}
{{- $dev := .root.Values.developer -}}
{{- with .root.Values.global.extraVolumeMounts }}
{{ toYaml . }}
{{- end }}
{{- if .csStore }}
- name: cs-store-mount
  mountPath: /cs_store
  readOnly: false
{{- end }}
{{- if .jwks }}
- name: jwks-mount
  mountPath: /keystore
  readOnly: false
{{- end }}
{{- if .ca }}
- name: ca-mount
  mountPath: /ca
  readOnly: false
{{- end }}
- name: container-entrypoint
  mountPath: /pre-run-hook.sh
  subPath: pre-run-hook.sh
{{- if and .coverage $dev.enabled $dev.enableCoverage }}
- name: container-entrypoint
  mountPath: /diracx-coveragerc
  subPath: coveragerc
- name: coverage-data
  mountPath: /coverage-reports
  readOnly: false
{{- end }}
{{- if and $dev.enabled $dev.mountedPythonModulesToInstall }}
- name: diracx-code-mount
  mountPath: {{ $dev.sourcePath }}
  readOnly: true
{{- range $module := $dev.mountedPythonModulesToInstall }}
- name: {{ base $module | lower }}-editable-install
  {{- if $dev.editableMountedPythonModules }}
  mountPath: {{ $dev.sourcePath }}/{{ $module }}/src/{{ base $module | replace "-" "_" }}.egg-info
  {{- else }}
  mountPath: {{ $dev.sourcePath }}/{{ $module }}/build
  {{- end }}
  readOnly: false
{{- end }}
{{- end }}
{{- end -}}
