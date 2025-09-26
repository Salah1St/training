{{/*  */}} 
{{- define "app.name" }}
  {{- default .Release.Name .Values.nameOverride }}
{{- end }}

{{- define "app.namespace" }}
    {{- printf "auct-%s" .Values.environment | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "app.servicename" }}
    {{- printf "auctlive-backend-auct-%s" .Values.service.name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- define "app.virtualservice" }}
    {{- printf "auctlive-be-%s-virtualservice" .Values.service.name | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "app.serviceurl" }}
    {{- printf "/api/%s" .Values.service.name | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "app.path" }}
    {{- default .Release.Name .Values.ingress.path | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "app.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "app.labels" -}}
helm.sh/chart: {{ include "app.chart" . }}
{{ include "app.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "app.selectorLabels" -}}
app.kubernetes.io/name: {{ include "app.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "app.resources" }}
    {{- $key := .Release.Name }}
    {{- $value := (printf "{{ .Values.resources.%s }}" $key) }}
{{- end }}

{{- define "app.autoscaling.metrics" }}
    {{- $key := .Release.Name }}
    {{- $value := (printf "{{ .Values.metric.%s }}" $key) }}
{{- end }}

{{- define "app.autoscaling.replicas" }}
    {{- $key := .Release.Name }}
    {{- $value := (printf "{{ .Values.replicas.%s }}" $key) }}
{{- end }}
{{/*
Expand the name of the chart.
*/}}
{{- define "auct-backend.name" -}}
{{- .Release.Name -}}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "auct-backend.fullname" -}}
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
{{- define "auct-backend.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "auct-backend.labels" -}}
helm.sh/chart: {{ include "auct-backend.chart" . }}
{{ include "auct-backend.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "auct-backend.selectorLabels" -}}
app.kubernetes.io/name: {{ include "auct-backend.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "auct-backend.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "auct-backend.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

