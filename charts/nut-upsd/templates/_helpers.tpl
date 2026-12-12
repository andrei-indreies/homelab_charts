# templates/_helpers.tpl

{{- define "nut-upsd.fullname" -}}
{{- .Release.Name }}-nut-upsd
{{- end -}}

{{- define "nut-upsd.secretName" -}}
{{- if .Values.existingSecret -}}
{{- .Values.existingSecret -}}
{{- else -}}
{{- .Values.secret.name | default "nut-upsd-secret" -}}
{{- end -}}
{{- end -}}

{{- define "nut-upsd.apiPasswordKey" -}}
{{- if .Values.existingSecret -}}
{{- (.Values.existingSecretKeys).apiPassword | default .Values.secret.apiPasswordKey | default "apiPassword" -}}
{{- else -}}
{{- .Values.secret.apiPasswordKey | default "apiPassword" -}}
{{- end -}}
{{- end -}}

{{- define "nut-upsd.serviceName" -}}
{{- .Values.service.name | default "nut-upsd" -}}
{{- end -}}
