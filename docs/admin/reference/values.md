## Requirements

| Repository | Name | Version |
|------------|------|---------|
|  | cert-manager-issuer | *.*.* |
| https://charts.bitnami.com/bitnami/ | mysql | 9.11.0 |
| https://charts.dexidp.io/ | dex | 0.14.2 |
| https://charts.jetstack.io | cert-manager | 1.13.1 |
| https://grafana.github.io/helm-charts | grafana | 6.61.2 |
| https://helm.elastic.co | elasticsearch | 8.5.1 |
| https://jaegertracing.github.io/helm-charts | jaeger | 0.71.14 |
| https://open-telemetry.github.io/opentelemetry-helm-charts | opentelemetry-collector | 0.68.0 |
| https://opensearch-project.github.io/helm-charts/ | opensearch | 2.13.1 |
| https://prometheus-community.github.io/helm-charts | prometheus | 25.0.0 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` |  |
| cert-manager-issuer.enabled | bool | `true` |  |
| cert-manager.enabled | bool | `true` |  |
| cert-manager.installCRDs | bool | `true` |  |
| cert-manager.startupapicheck.enabled | bool | `true` |  |
| cleanupAuthDB.enabled | bool | `true` | Enable the AuthDB cleanup CronJob |
| cleanupAuthDB.resources | object | `{}` |  |
| cleanupAuthDB.schedule | string | `"0 0 1 * *"` | Cron schedule for AuthDB cleanup (default: monthly on the 1st) |
| developer.autoReload | bool | `true` | Enable automatic reloading inside uvicorn when the sources change Used by the integration tests for running closer to prod setup |
| developer.editableMountedPythonModules | bool | `true` | Use pip install -e for mountedPythonModulesToInstall This is used by the integration tests because editable install might behave differently |
| developer.enableCoverage | bool | `false` | Enable collection of coverage reports (intended for CI usage only) |
| developer.enabled | bool | `false` |  |
| developer.ipAlias | string | `nil` | The IP that the demo is running at |
| developer.localCSPath | string | `"/local_cs_store"` | If set, mount the CS stored localy instead of initializing a default one |
| developer.mountedNodeModuleToInstall | string | `nil` | Node module to install |
| developer.mountedPythonModulesToInstall | list | `[]` | List of packages which are mounted into developer.sourcePath and should be installed with pip install SOURCEPATH/... |
| developer.nodeImage | string | `"library/node:24-alpine"` | Image to use for the webapp if nodeModuleToInstall is set |
| developer.nodeWorkspacesDirectories | list | `[]` | List of node workspace directories to manage in the diracx-web container (node_modules) |
| developer.offline | bool | `false` | Make it possible to launch the demo without having an internet connection |
| developer.sourcePath | string | `"/diracx_source"` | Path from which to mount source of DIRACX |
| developer.testDatabases.mariadb.enabled | bool | `false` | Deploy an empty MariaDB server, using the root password of the MySQL of this chart (requires developer.enabled and mysql.enabled) |
| developer.testDatabases.mariadb.image.repository | string | `"mariadb"` |  |
| developer.testDatabases.mariadb.image.tag | string | `"11.4"` |  |
| developer.urls | object | `{}` | URLs which can be used to access various components of the demo (diracx, seaweedfs, dex, etc). They are used by the diracx tests |
| dex."https.enabled" | bool | `false` |  |
| dex.config.enablePasswordDB | bool | `true` |  |
| dex.config.expiry.authRequests | string | `"24h"` |  |
| dex.config.expiry.deviceRequests | string | `"5m"` |  |
| dex.config.expiry.idTokens | string | `"24h"` |  |
| dex.config.expiry.signingKeys | string | `"6h"` |  |
| dex.config.issuer | string | `"http://anything:32002"` |  |
| dex.config.logger.format | string | `"text"` |  |
| dex.config.logger.level | string | `"debug"` |  |
| dex.config.oauth2.alwaysShowLoginScreen | bool | `false` |  |
| dex.config.oauth2.responseTypes[0] | string | `"code"` |  |
| dex.config.oauth2.skipApprovalScreen | bool | `false` |  |
| dex.config.staticClients | list | `[]` |  |
| dex.config.staticPasswords | list | `[]` |  |
| dex.config.storage.config.file | string | `"/tmp/dex.db"` |  |
| dex.config.storage.type | string | `"sqlite3"` |  |
| dex.config.web.http | int | `8000` |  |
| dex.enabled | bool | `true` |  |
| dex.image.tag | string | `"v2.41.1"` |  |
| dex.ingress.enabled | bool | `false` |  |
| dex.service.ports.http.nodePort | int | `32002` |  |
| dex.service.ports.http.port | int | `8000` |  |
| dex.service.type | string | `"NodePort"` |  |
| diracx.hostname | string | `""` | Required: The hostname where the webapp/API is running |
| diracx.osDbs.GlobalIndexPrefix | string | `nil` | Global prefix to be applied to all OpenSearch indices When set, this will add DIRACX_FACTORY_OS_GLOBAL_PREFIX to the secrets |
| diracx.osDbs.dbs | string | `nil` | Which DiracX OpenSearch DBs are used? |
| diracx.osDbs.default | string | `nil` |  |
| diracx.pythonModulesToInstall | list | `[]` | List of install specifications to pass to pip before launching each container |
| diracx.service.port | int | `8000` |  |
| diracx.settings | object | "e.g. DIRACX_CONFIG_BACKEND_URL=..." | Settings to inject into the API container via environment variables |
| diracx.settings.DIRACX_CONFIG_BACKEND_URL | string | `"git+https://gitlab.invalid/myvo/diracx-config"` | URL to get the diracx config |
| diracx.settings.DIRACX_LOG_FORMAT | string | `"text"` | Format of the logs: json (one JSON object per line, for log collectors) or text |
| diracx.settings.DIRACX_SANDBOX_STORE_BUCKET_NAME | string | `"sandboxes-store"` | Name of the bucket for the sandbox |
| diracx.settings.DIRACX_SERVICE_AUTH_TOKEN_KEYSTORE | string | `"file:///keystore/jwks.json"` | path storing the token key |
| diracx.settings.DIRACX_SERVICE_TRANSFORMATIONS_ENABLED | string | `"false"` | Enable the DiracX transformations service (needs the TransformationDB, see the installation guide) |
| diracx.sqlDbs.dbs | string | `nil` | Which DiracX MySQL DBs are used? |
| diracx.sqlDbs.default | string | `nil` | default credentials |
| diracx.tasks | string | `nil` | Task worker configuration |
| diracxWeb.branch | string | `""` |  |
| diracxWeb.repoURL | string | `""` | install specification to pass to npm before launching container |
| diracxWeb.service.port | int | `8080` |  |
| elasticsearch."discovery.seed_hosts"[0] | string | `"elasticsearch-master-headless"` |  |
| elasticsearch.clusterHealthCheckParams | string | `"local=true"` |  |
| elasticsearch.enabled | bool | `false` |  |
| elasticsearch.esJavaOpts | string | `"-Xms256m -Xmx256m"` |  |
| elasticsearch.replicas | int | `1` |  |
| elasticsearch.resources.limits.cpu | string | `"1000m"` |  |
| elasticsearch.resources.limits.memory | string | `"1Gi"` |  |
| elasticsearch.resources.requests.cpu | string | `"100m"` |  |
| elasticsearch.resources.requests.memory | string | `"512M"` |  |
| elasticsearch.secret.password | string | `"elastic"` |  |
| elasticsearch.volumeClaimTemplate.accessModes[0] | string | `"ReadWriteOnce"` |  |
| elasticsearch.volumeClaimTemplate.resources.requests.storage | string | `"100M"` |  |
| elasticsearch.volumeClaimTemplate.storageClassName | string | `"standard"` |  |
| fullnameOverride | string | `""` |  |
| gateway.addresses | list | `[]` | Optional addresses requested for the Gateway |
| gateway.className | string | `""` | Required when Gateway is enabled: name of the GatewayClass provided by the installed controller |
| gateway.enabled | bool | `false` | Use Gateway API instead of Ingress. Production defaults to Ingress; the demo always enables Gateway API. |
| gateway.port | int | `443` | Incoming HTTPS port |
| gateway.tlsSecretName | string | `"diracx-tls"` | Secret containing the HTTPS certificate and private key |
| global.activeDeadlineSeconds | int | `900` | timeout for job deadlines |
| global.batchJobTTL | int | `600` | How long should batch jobs be retained after completing? |
| global.extraVolumeMounts | list | `[]` | Additional volumeMounts added to every container running a DiracX image (see `global.extraVolumes`). |
| global.extraVolumes | list | `[]` | Additional volumes added to every pod running a DiracX image (services, CLI, task workers/scheduler and the init/validation jobs), e.g. to provide a CA trust store such as the EGI one. Must be used together with `global.extraVolumeMounts`. |
| global.imagePullPolicy | string | `"Always"` |  |
| global.images.busybox.registryType | string | `"dockerhub"` |  |
| global.images.busybox.repository | string | `"library/busybox"` |  |
| global.images.busybox.tag | string | `"latest"` |  |
| global.images.client.repository | string | `"diracgrid/diracx/client"` |  |
| global.images.diracx_base_image.repository | string | `"diracgrid/diracx/base"` |  |
| global.images.dockerhub_registry | string | `"docker.io"` |  |
| global.images.ghcr_registry | string | `"ghcr.io"` |  |
| global.images.redisTasks.registryType | string | `"dockerhub"` |  |
| global.images.redisTasks.repository | string | `"library/redis"` |  |
| global.images.redisTasks.tag | string | `"7.4.2-alpine"` |  |
| global.images.secret_generation.repository | string | `"diracgrid/diracx/secret-generation"` |  |
| global.images.services.repository | string | `"diracgrid/diracx/services"` |  |
| global.images.tag | string | the chart `appVersion` | Tag of the DiracX images |
| global.images.tasks.repository | string | `"diracgrid/diracx/tasks"` |  |
| global.images.web.repository | string | `"diracgrid/diracx-web/static"` |  |
| global.images.web.tag | string | the release pinned by this chart version | Tag of the diracx-web image |
| global.serviceAccount.name | string | `""` | Fallback name of a pre-existing ServiceAccount for the init jobs, used when initSecrets.serviceAccount.create is false and its name is not set |
| global.storageClassName | string | `"standard"` |  |
| grafana.datasources."datasources.yaml".apiVersion | int | `1` |  |
| grafana.datasources."datasources.yaml".datasources[0].name | string | `"Jaeger"` |  |
| grafana.datasources."datasources.yaml".datasources[0].type | string | `"jaeger"` |  |
| grafana.datasources."datasources.yaml".datasources[0].url | string | `"http://diracx-demo-jaeger-query:16686"` |  |
| grafana.datasources."datasources.yaml".datasources[1].name | string | `"Prometheus"` |  |
| grafana.datasources."datasources.yaml".datasources[1].type | string | `"prometheus"` |  |
| grafana.datasources."datasources.yaml".datasources[1].url | string | `"http://diracx-demo-prometheus-server:80"` |  |
| grafana.datasources."datasources.yaml".datasources[2].basicAuth | bool | `true` |  |
| grafana.datasources."datasources.yaml".datasources[2].basicAuthUser | string | `"elastic"` |  |
| grafana.datasources."datasources.yaml".datasources[2].database | string | `"diracx_otel_logs_index"` |  |
| grafana.datasources."datasources.yaml".datasources[2].isDefault | bool | `false` |  |
| grafana.datasources."datasources.yaml".datasources[2].jsonData.esVersion | string | `"8.5.1"` |  |
| grafana.datasources."datasources.yaml".datasources[2].jsonData.logMessageField | string | `"full_message"` |  |
| grafana.datasources."datasources.yaml".datasources[2].jsonData.maxConcurrentShardRequests | int | `10` |  |
| grafana.datasources."datasources.yaml".datasources[2].jsonData.timeField | string | `"@timestamp"` |  |
| grafana.datasources."datasources.yaml".datasources[2].jsonData.timeout | int | `300` |  |
| grafana.datasources."datasources.yaml".datasources[2].jsonData.tlsSkipVerify | bool | `true` |  |
| grafana.datasources."datasources.yaml".datasources[2].name | string | `"Elasticsearch"` |  |
| grafana.datasources."datasources.yaml".datasources[2].secureJsonData.basicAuthPassword | string | `"elastic"` |  |
| grafana.datasources."datasources.yaml".datasources[2].type | string | `"elasticsearch"` |  |
| grafana.datasources."datasources.yaml".datasources[2].url | string | `"https://elasticsearch-master:9200"` |  |
| grafana.enabled | bool | `false` |  |
| grafana.service.nodePort | int | `32004` |  |
| grafana.service.port | int | `32004` |  |
| grafana.service.type | string | `"NodePort"` |  |
| grafana.sidecar.dashboards.enabled | bool | `true` |  |
| grafana.sidecar.dashboards.folder | string | `"/var/lib/grafana/dashboards/default"` |  |
| grafana.sidecar.dashboards.label | string | `"grafana_dashboard"` |  |
| grafana.sidecar.dashboards.labelValue | string | `"1"` |  |
| imagePullSecrets | list | `[]` | Secrets used to pull images, added to every diracx pod |
| indigoiam.config.initial_client.id | string | `nil` |  |
| indigoiam.config.initial_client.secret | string | `nil` |  |
| indigoiam.config.issuer | string | `"http://anything:32003"` |  |
| indigoiam.enabled | bool | `false` |  |
| indigoiam.image.repository | string | `"indigoiam/iam-login-service"` |  |
| indigoiam.image.tag | string | `"v1.8.3.rc.20231211"` |  |
| indigoiam.service.nodePort | int | `32003` |  |
| indigoiam.service.port | int | `8080` |  |
| indigoiam.service.type | string | `"NodePort"` |  |
| ingress.annotations | object | `{}` |  |
| ingress.className | string | `"nginx"` |  |
| ingress.enabled | bool | `true` |  |
| ingress.tlsSecretName | string | `"diracx-tls"` |  |
| initKeyStore.enabled | bool | `true` |  |
| initOs.annotations | object | `{}` | Annotations added to the init-os job pod |
| initOs.enabled | bool | `true` |  |
| initOs.resources | object | `{}` |  |
| initSecrets.annotations | object | `{}` | Annotations added to the init-secrets job pod |
| initSecrets.enabled | bool | `true` |  |
| initSecrets.nameOverride | string | `""` | Override the name of the init-secrets RBAC resources (default: init-secrets) |
| initSecrets.rbac.create | bool | `true` |  |
| initSecrets.resources | object | `{}` |  |
| initSecrets.serviceAccount.create | bool | `true` |  |
| initSecrets.serviceAccount.name | string | `nil` |  |
| initSql.annotations | object | `{}` | Annotations added to the init-sql job pod |
| initSql.enabled | bool | `true` |  |
| initSql.resources | object | `{}` |  |
| jaeger.agent.enabled | bool | `false` |  |
| jaeger.allInOne.enabled | bool | `true` |  |
| jaeger.collector.enabled | bool | `false` |  |
| jaeger.enabled | bool | `false` |  |
| jaeger.provisionDataStore.cassandra | bool | `false` |  |
| jaeger.query.enabled | bool | `false` |  |
| jaeger.storage.type | string | `"none"` |  |
| mysql.auth.createDatabase | bool | `false` |  |
| mysql.auth.existingSecret | string | `"mysql-secret"` |  |
| mysql.auth.username | string | `"sqldiracx"` |  |
| mysql.enabled | bool | `true` |  |
| mysql.image.repository | string | `"bitnamilegacy/mysql"` |  |
| mysql.initdbScriptsConfigMap | string | `"mysql-init-diracx-dbs"` |  |
| nameOverride | string | `""` |  |
| nodeSelector | object | `{}` |  |
| opensearch.config | object | `{}` |  |
| opensearch.enabled | bool | `true` |  |
| opensearch.opensearchJavaOpts | string | `"-Xms256m -Xmx256m"` |  |
| opensearch.resources.requests.cpu | string | `"100m"` |  |
| opensearch.resources.requests.memory | string | `"100Mi"` |  |
| opensearch.singleNode | bool | `true` |  |
| opentelemetry-collector.config.exporters.elasticsearch/log.endpoints[0] | string | `"https://elastic:elastic@elasticsearch-master:9200"` |  |
| opentelemetry-collector.config.exporters.elasticsearch/log.logs_index | string | `"diracx_otel_logs_index"` |  |
| opentelemetry-collector.config.exporters.elasticsearch/log.sending_queue.enabled | bool | `true` |  |
| opentelemetry-collector.config.exporters.elasticsearch/log.sending_queue.num_consumers | int | `20` |  |
| opentelemetry-collector.config.exporters.elasticsearch/log.sending_queue.queue_size | int | `1000` |  |
| opentelemetry-collector.config.exporters.elasticsearch/log.tls.insecure_skip_verify | bool | `true` |  |
| opentelemetry-collector.config.exporters.logging.loglevel | string | `"debug"` |  |
| opentelemetry-collector.config.exporters.otlp/jaeger.endpoint | string | `"diracx-demo-jaeger-collector:4317"` |  |
| opentelemetry-collector.config.exporters.otlp/jaeger.tls.insecure | bool | `true` |  |
| opentelemetry-collector.config.exporters.prometheus.endpoint | string | `":8889"` |  |
| opentelemetry-collector.config.exporters.prometheus.metric_expiration | string | `"180m"` |  |
| opentelemetry-collector.config.exporters.prometheus.resource_to_telemetry_conversion.enabled | bool | `true` |  |
| opentelemetry-collector.config.exporters.prometheus.send_timestamps | bool | `true` |  |
| opentelemetry-collector.config.receivers.jaeger | string | `nil` |  |
| opentelemetry-collector.config.receivers.otlp.protocols.grpc | object | `{}` |  |
| opentelemetry-collector.config.receivers.otlp.protocols.http | object | `{}` |  |
| opentelemetry-collector.config.receivers.prometheus | string | `nil` |  |
| opentelemetry-collector.config.service.pipelines.logs.exporters[0] | string | `"elasticsearch/log"` |  |
| opentelemetry-collector.config.service.pipelines.logs.exporters[1] | string | `"logging"` |  |
| opentelemetry-collector.config.service.pipelines.logs.receivers[0] | string | `"otlp"` |  |
| opentelemetry-collector.config.service.pipelines.metrics.exporters[0] | string | `"prometheus"` |  |
| opentelemetry-collector.config.service.pipelines.metrics.exporters[1] | string | `"logging"` |  |
| opentelemetry-collector.config.service.pipelines.metrics.receivers[0] | string | `"otlp"` |  |
| opentelemetry-collector.config.service.pipelines.traces.exporters[0] | string | `"otlp/jaeger"` |  |
| opentelemetry-collector.config.service.pipelines.traces.exporters[1] | string | `"logging"` |  |
| opentelemetry-collector.config.service.pipelines.traces.receivers[0] | string | `"otlp"` |  |
| opentelemetry-collector.enabled | bool | `false` |  |
| opentelemetry-collector.mode | string | `"deployment"` |  |
| opentelemetry-collector.ports.promexp.containerPort | int | `8889` |  |
| opentelemetry-collector.ports.promexp.enabled | bool | `true` |  |
| opentelemetry-collector.ports.promexp.hostPort | int | `8889` |  |
| opentelemetry-collector.ports.promexp.protocol | string | `"TCP"` |  |
| opentelemetry-collector.ports.promexp.servicePort | int | `8889` |  |
| opentelemetry-collector.presets.kubeletMetrics.enabled | bool | `false` |  |
| opentelemetry-collector.presets.kubernetesAttributes.enabled | bool | `false` |  |
| opentelemetry-collector.presets.logsCollection.enabled | bool | `false` |  |
| podAnnotations | object | `{}` |  |
| podSecurityContext | object | `{}` |  |
| prometheus.alertmanager.enabled | bool | `false` |  |
| prometheus.enabled | bool | `false` |  |
| prometheus.kube-state-metrics.enabled | bool | `false` |  |
| prometheus.prometheus-node-exporter.enabled | bool | `false` |  |
| prometheus.server.persistentVolume.enabled | bool | `false` |  |
| prometheus.serverFiles."prometheus.yml".scrape_configs[0].job_name | string | `"otel"` |  |
| prometheus.serverFiles."prometheus.yml".scrape_configs[0].scrape_interval | string | `"10s"` |  |
| prometheus.serverFiles."prometheus.yml".scrape_configs[0].static_configs[0].targets[0] | string | `"diracx-demo-opentelemetry-collector:8889"` |  |
| redisTasks.enabled | bool | `true` |  |
| redisTasks.port | int | `6379` |  |
| redisTasks.resources | object | `{}` |  |
| replicaCount | int | `1` |  |
| replicaCountWeb | int | `1` |  |
| resources | object | `{}` | Resources of the diracx services, cli and web containers. Also the default for the task workers and scheduler. |
| seaweedfs.config.bucket | string | `"demo-sandboxes"` |  |
| seaweedfs.config.configMap.data."seaweedfs-s3.json" | string | `"{\n  \"identities\": [\n    {\n      \"name\": \"admin\",\n      \"credentials\": [\n        {\n          \"accessKey\": \"console\",\n          \"secretKey\": \"console123\"\n        }\n      ],\n      \"actions\": [\"Admin\", \"Read\", \"Write\", \"List\", \"Tagging\"]\n    }\n  ]\n}\n"` |  |
| seaweedfs.config.configMap.name | string | `"seaweedfs-s3-config"` |  |
| seaweedfs.enabled | bool | `false` |  |
| seaweedfs.image.repository | string | `"chrislusf/seaweedfs"` |  |
| seaweedfs.image.tag | float | `4.23` |  |
| seaweedfs.mode | string | `"mini"` |  |
| seaweedfs.persistence.accessModes[0] | string | `"ReadWriteOnce"` |  |
| seaweedfs.persistence.size | string | `"1Gi"` |  |
| seaweedfs.persistence.storageClass | string | `"standard"` |  |
| securityContext | object | `{}` |  |
| serviceAccount.annotations | object | `{}` | Annotations to add to the service account |
| serviceAccount.create | bool | `true` | Specifies whether a service account should be created |
| serviceAccount.name | string | `""` | The name of the service account to use. If not set and create is true, a name is generated using the fullname template |
| taskWorkers.enabled | bool | `true` |  |
| taskWorkers.scheduler.resources | object | `{}` |  |
| taskWorkers.workers.large.maxConcurrentTasks | int | `10` |  |
| taskWorkers.workers.large.replicaCount | int | `1` |  |
| taskWorkers.workers.large.resources | object | `{}` |  |
| taskWorkers.workers.medium.maxConcurrentTasks | int | `10` |  |
| taskWorkers.workers.medium.replicaCount | int | `1` |  |
| taskWorkers.workers.medium.resources | object | `{}` |  |
| taskWorkers.workers.small.maxConcurrentTasks | int | `10` |  |
| taskWorkers.workers.small.replicaCount | int | `1` |  |
| taskWorkers.workers.small.resources | object | `{}` |  |
| tolerations | list | `[]` |  |

----------------------------------------------
Autogenerated from chart metadata using [helm-docs v1.14.2](https://github.com/norwoodj/helm-docs/releases/v1.14.2)
