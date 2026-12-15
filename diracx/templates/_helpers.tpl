{{/*
Expand the name of the chart.
*/}}
{{- define "diracx.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "diracx.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "diracx.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "diracx.labels" -}}
helm.sh/chart: {{ include "diracx.chart" . }}
{{ include "diracx.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "diracx.selectorLabels" -}}
app.kubernetes.io/name: {{ include "diracx.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Selector labels of a diracx component (web, cli, task-redis, ...).
Usage: {{ include "diracx.componentSelectorLabels" (dict "root" . "component" "web") }}
*/}}
{{- define "diracx.componentSelectorLabels" -}}
app.kubernetes.io/name: {{ include "diracx.name" .root }}-{{ .component }}
app.kubernetes.io/instance: {{ .root.Release.Name }}-{{ .component }}
{{- end }}

{{- define "diracx.taskRedisName" -}}
{{- printf "%s-task-redis" (include "diracx.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "diracx.taskWorkerName" -}}
{{- $root := .root -}}
{{- $size := .size -}}
{{- printf "%s-task-worker-%s" (include "diracx.fullname" $root) $size | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "diracx.taskSchedulerName" -}}
{{- printf "%s-task-scheduler" (include "diracx.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Create the name of the service account to use
*/}}
{{- define "diracx.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "diracx.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Name of a helm hook job: <release>-<name>-<revision>-<random>.
Due to the job only being allowed to run once, we add the chart revision so helm
upgrades don't cause errors trying to create the already ran job.
Due to the helm delete not cleaning up these jobs, we add a random value to
reduce collisions.
Usage: {{ include "diracx.jobname" (dict "root" . "name" "init-sql") }}
*/}}
{{- define "diracx.jobname" -}}
{{- $name := printf "%s-%s" .root.Release.Name .name | trunc 55 | trimSuffix "-" -}}
{{- $rand := randAlphaNum 3 | lower }}
{{- printf "%s-%d-%s" $name .root.Release.Revision $rand | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Return the name template for shared-secrets job.
*/}}
{{- define "initSecrets.name" -}}
{{- $sharedSecretValues := index .Values "initSecrets" -}}
{{- default "init-secrets" $sharedSecretValues.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Create the name of the service account to use for initSecrets job
*/}}
{{- define "initSecrets.serviceAccountName" -}}
{{- $initSecretsValues := index .Values "initSecrets" -}}
{{- if $initSecretsValues.serviceAccount.create -}}
    {{ default (printf "%s-init-secrets" .Release.Name) $initSecretsValues.serviceAccount.name }}
{{- else -}}
    {{ coalesce $initSecretsValues.serviceAccount.name .Values.global.serviceAccount.name "default" }}
{{- end -}}
{{- end -}}
