{
  alertmanager: {
    // The SecurityContext for alertmanager containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { alertmanager+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { alertmanager+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { alertmanager+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { alertmanager+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { alertmanager+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { alertmanager+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { alertmanager+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { alertmanager+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { alertmanager+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { alertmanager+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { alertmanager+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { alertmanager+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { alertmanager+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { alertmanager+: { tolerations: std.map(f, super.tolerations) } },
    persistence: {
      withSubPath(subPath): { alertmanager+: { persistence+: { subPath: subPath } } },
    },
    persistentVolume: {
      // Transforms each element using the function f.
      mapAccessModes(f): { alertmanager+: { persistentVolume+: { accessModes: std.map(f, super.accessModes) } } },
      withAccessModes(accessModes): { alertmanager+: { persistentVolume+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { alertmanager+: { persistentVolume+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      withAnnotations(annotations): { alertmanager+: { persistentVolume+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { alertmanager+: { persistentVolume+: { annotations+: annotations } } },
      // Enable StatefulSetAutoDeletePVC feature https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/#persistentvolumeclaim-retention
      //
      // Default: `false`
      withEnableRetentionPolicy(enableRetentionPolicy): { alertmanager+: { persistentVolume+: { enableRetentionPolicy: enableRetentionPolicy } } },
      // Default: `true`
      withEnabled(enabled): { alertmanager+: { persistentVolume+: { enabled: enabled } } },
      withLabels(labels): { alertmanager+: { persistentVolume+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { alertmanager+: { persistentVolume+: { labels+: labels } } },
      // Default: `"storage"`
      withName(name): { alertmanager+: { persistentVolume+: { name: name } } },
      // Default: `"1Gi"`
      withSize(size): { alertmanager+: { persistentVolume+: { size: size } } },
      // Default: `""`
      withSubPath(subPath): { alertmanager+: { persistentVolume+: { subPath: subPath } } },
      // Default: `"Retain"`
      withWhenDeleted(whenDeleted): { alertmanager+: { persistentVolume+: { whenDeleted: whenDeleted } } },
      // Default: `"Retain"`
      withWhenScaled(whenScaled): { alertmanager+: { persistentVolume+: { whenScaled: whenScaled } } },
    },
    // Pod Disruption Budget for alertmanager, this will be applied across availability zones to prevent losing redundancy
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { alertmanager+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { alertmanager+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { alertmanager+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { alertmanager+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { alertmanager+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `45`
      withInitialDelaySeconds(initialDelaySeconds): { alertmanager+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"10m"`
        withCpu(cpu): { alertmanager+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"32Mi"`
        withMemory(memory): { alertmanager+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { alertmanager+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { alertmanager+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { alertmanager+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { alertmanager+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { alertmanager+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { alertmanager+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { alertmanager+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { alertmanager+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { alertmanager+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { alertmanager+: { service+: { labels+: labels } } },
      // Default: `"ClusterIP"`
      withType(type): { alertmanager+: { service+: { type: type } } },
    },
    // Dedicated service account for alertmanager pods. If not set, the default service account defined at the begining of this file will be used. This service account can be used even if the default one is not set.
    serviceAccount: {
      withAnnotations(annotations): { alertmanager+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { alertmanager+: { serviceAccount+: { annotations+: annotations } } },
      // Default: `false`
      withCreate(create): { alertmanager+: { serviceAccount+: { create: create } } },
      withLabels(labels): { alertmanager+: { serviceAccount+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { alertmanager+: { serviceAccount+: { labels+: labels } } },
      // Alertmanager specific service account name. If not set and create is set to true, the default name will be the default mimir service account's name with the "-alertmanager" suffix.
      //
      // Default: `""`
      withName(name): { alertmanager+: { serviceAccount+: { name: name } } },
    },
    statefulSet: {
      // Default: `true`
      withEnabled(enabled): { alertmanager+: { statefulSet+: { enabled: enabled } } },
    },
    // updateStrategy of the alertmanager statefulset. This is ignored when alertmanager.zoneAwareReplication.enabled=true.
    statefulStrategy: {
      // Default: `"RollingUpdate"`
      withType(type): { alertmanager+: { statefulStrategy+: { type: type } } },
    },
    strategy: {
      rollingUpdate: {
        // Default: `0`
        withMaxSurge(maxSurge): { alertmanager+: { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `1`
        withMaxUnavailable(maxUnavailable): { alertmanager+: { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { alertmanager+: { strategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { alertmanager+: { strategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { alertmanager+: { strategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { alertmanager+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { alertmanager+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { alertmanager+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    // Pod affinity settings for the alertmanager. This is ignored when alertmanager.zoneAwareReplication.enabled=true.
    withAffinity(affinity): { alertmanager+: { affinity: affinity } },
    // Pod affinity settings for the alertmanager. This is ignored when alertmanager.zoneAwareReplication.enabled=true.
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { alertmanager+: { affinity+: affinity } },
    withAnnotations(annotations): { alertmanager+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { alertmanager+: { annotations+: annotations } },
    // The SecurityContext for alertmanager containers
    withContainerSecurityContext(containerSecurityContext): { alertmanager+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for alertmanager containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { alertmanager+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { alertmanager+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { alertmanager+: { dnsConfig+: dnsConfig } },
    // Default: `true`
    withEnabled(enabled): { alertmanager+: { enabled: enabled } },
    withEnv(env): { alertmanager+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { alertmanager+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { alertmanager+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { alertmanager+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { alertmanager+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { alertmanager+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { alertmanager+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { alertmanager+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { alertmanager+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { alertmanager+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { alertmanager+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { alertmanager+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Fallback config for alertmanager. When a tenant doesn't have an Alertmanager configuration, the Grafana Mimir Alertmanager uses the fallback configuration.
    //
    // Default: `"receivers:\n    - name: default-receiver\nroute:\n    receiver: default-receiver\n"`
    withFallbackConfig(fallbackConfig): { alertmanager+: { fallbackConfig: fallbackConfig } },
    // Allows to override the container image of the alertmanager component. When set it takes precedence over what is defined in global "image".
    withImage(image): { alertmanager+: { image: image } },
    withInitContainers(initContainers): { alertmanager+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { alertmanager+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // NodeSelector to pin alertmanager pods to certain set of nodes. This is ignored when alertmanager.zoneAwareReplication.enabled=true.
    withNodeSelector(nodeSelector): { alertmanager+: { nodeSelector: nodeSelector } },
    // NodeSelector to pin alertmanager pods to certain set of nodes. This is ignored when alertmanager.zoneAwareReplication.enabled=true.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { alertmanager+: { nodeSelector+: nodeSelector } },
    withPersistence(persistence): { alertmanager+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { alertmanager+: { persistence+: persistence } },
    withPersistentVolume(persistentVolume): { alertmanager+: { persistentVolume: persistentVolume } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeMixin(persistentVolume): { alertmanager+: { persistentVolume+: persistentVolume } },
    withPodAnnotations(podAnnotations): { alertmanager+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { alertmanager+: { podAnnotations+: podAnnotations } },
    // Pod Disruption Budget for alertmanager, this will be applied across availability zones to prevent losing redundancy
    withPodDisruptionBudget(podDisruptionBudget): { alertmanager+: { podDisruptionBudget: podDisruptionBudget } },
    // Pod Disruption Budget for alertmanager, this will be applied across availability zones to prevent losing redundancy
    //
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { alertmanager+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { alertmanager+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { alertmanager+: { podLabels+: podLabels } },
    // The name of the PriorityClass for alertmanager pods
    withPriorityClassName(priorityClassName): { alertmanager+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { alertmanager+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { alertmanager+: { readinessProbe+: readinessProbe } },
    // Total number of replicas for the alertmanager across all availability zones If alertmanager.zoneAwareReplication.enabled=false, this number is taken as is. Otherwise each zone starts `ceil(replicas / number_of_zones)` number of pods. E.g. if 'replicas' is set to 4 and there are 3 zones, then 4/3=1.33 and after rounding up it means 2 pods per zone are started.
    //
    // Default: `1`
    withReplicas(replicas): { alertmanager+: { replicas: replicas } },
    withResources(resources): { alertmanager+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { alertmanager+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { alertmanager+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Optionally set the scheduler for pods of the alertmanager
    //
    // Default: `""`
    withSchedulerName(schedulerName): { alertmanager+: { schedulerName: schedulerName } },
    // SecurityContext override for alermeneger pods
    withSecurityContext(securityContext): { alertmanager+: { securityContext: securityContext } },
    // SecurityContext override for alermeneger pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { alertmanager+: { securityContext+: securityContext } },
    withService(service): { alertmanager+: { service: service } },
    // Dedicated service account for alertmanager pods. If not set, the default service account defined at the begining of this file will be used. This service account can be used even if the default one is not set.
    withServiceAccount(serviceAccount): { alertmanager+: { serviceAccount: serviceAccount } },
    // Dedicated service account for alertmanager pods. If not set, the default service account defined at the begining of this file will be used. This service account can be used even if the default one is not set.
    //
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { alertmanager+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { alertmanager+: { service+: service } },
    withStatefulSet(statefulSet): { alertmanager+: { statefulSet: statefulSet } },
    // **Note:** This function merges passed data with existing values
    withStatefulSetMixin(statefulSet): { alertmanager+: { statefulSet+: statefulSet } },
    // updateStrategy of the alertmanager statefulset. This is ignored when alertmanager.zoneAwareReplication.enabled=true.
    withStatefulStrategy(statefulStrategy): { alertmanager+: { statefulStrategy: statefulStrategy } },
    // updateStrategy of the alertmanager statefulset. This is ignored when alertmanager.zoneAwareReplication.enabled=true.
    //
    // **Note:** This function merges passed data with existing values
    withStatefulStrategyMixin(statefulStrategy): { alertmanager+: { statefulStrategy+: statefulStrategy } },
    withStrategy(strategy): { alertmanager+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { alertmanager+: { strategy+: strategy } },
    // Default: `900`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { alertmanager+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { alertmanager+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { alertmanager+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { alertmanager+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { alertmanager+: { topologySpreadConstraints+: topologySpreadConstraints } },
    // Options to configure zone-aware replication for alertmanager Example configuration with full geographical redundancy: rollout_operator: enabled: true alertmanager: zoneAwareReplication: enabled: true topologyKey: 'kubernetes.io/hostname'  # This generates default anti-affinity rules zones:  # Zone list has to be fully redefined for modification. Update with you actual zones or skip to use logical zones only. - name: zone-a nodeSelector: topology.kubernetes.io/zone: us-central1-a - name: zone-b nodeSelector: topology.kubernetes.io/zone: us-central1-b - name: zone-c nodeSelector: topology.kubernetes.io/zone: us-central1-c
    withZoneAwareReplication(zoneAwareReplication): { alertmanager+: { zoneAwareReplication: zoneAwareReplication } },
    // Options to configure zone-aware replication for alertmanager Example configuration with full geographical redundancy: rollout_operator: enabled: true alertmanager: zoneAwareReplication: enabled: true topologyKey: 'kubernetes.io/hostname'  # This generates default anti-affinity rules zones:  # Zone list has to be fully redefined for modification. Update with you actual zones or skip to use logical zones only. - name: zone-a nodeSelector: topology.kubernetes.io/zone: us-central1-a - name: zone-b nodeSelector: topology.kubernetes.io/zone: us-central1-b - name: zone-c nodeSelector: topology.kubernetes.io/zone: us-central1-c
    //
    // **Note:** This function merges passed data with existing values
    withZoneAwareReplicationMixin(zoneAwareReplication): { alertmanager+: { zoneAwareReplication+: zoneAwareReplication } },
    // Options to configure zone-aware replication for alertmanager Example configuration with full geographical redundancy: rollout_operator: enabled: true alertmanager: zoneAwareReplication: enabled: true topologyKey: 'kubernetes.io/hostname'  # This generates default anti-affinity rules zones:  # Zone list has to be fully redefined for modification. Update with you actual zones or skip to use logical zones only. - name: zone-a nodeSelector: topology.kubernetes.io/zone: us-central1-a - name: zone-b nodeSelector: topology.kubernetes.io/zone: us-central1-b - name: zone-c nodeSelector: topology.kubernetes.io/zone: us-central1-c
    zoneAwareReplication: {
      // Transforms each element using the function f.
      mapZones(f): { alertmanager+: { zoneAwareReplication+: { zones: std.map(f, super.zones) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapZonesByName(name, transformFunc): { alertmanager+: { zoneAwareReplication+: { zones: [if c.name == name then transformFunc(c) else c for c in super.zones] } } },
      // Auxiliary values for migration, see https://grafana.com/docs/helm-charts/mimir-distributed/latest/migration-guides/migrate-from-single-zone-with-helm/
      migration: {
        // Indicate if migration is ongoing for multi zone alertmanager
        //
        // Default: `false`
        withEnabled(enabled): { alertmanager+: { zoneAwareReplication+: { migration+: { enabled: enabled } } } },
        // Start zone-aware alertmanagers
        //
        // Default: `false`
        withWritePath(writePath): { alertmanager+: { zoneAwareReplication+: { migration+: { writePath: writePath } } } },
      },
      // Enable zone-aware replication for alertmanager
      //
      // Default: `false`
      withEnabled(enabled): { alertmanager+: { zoneAwareReplication+: { enabled: enabled } } },
      // Maximum number of alertmanagers that can be unavailable per zone during rollout
      //
      // Default: `2`
      withMaxUnavailable(maxUnavailable): { alertmanager+: { zoneAwareReplication+: { maxUnavailable: maxUnavailable } } },
      // Auxiliary values for migration, see https://grafana.com/docs/helm-charts/mimir-distributed/latest/migration-guides/migrate-from-single-zone-with-helm/
      withMigration(migration): { alertmanager+: { zoneAwareReplication+: { migration: migration } } },
      // Auxiliary values for migration, see https://grafana.com/docs/helm-charts/mimir-distributed/latest/migration-guides/migrate-from-single-zone-with-helm/
      //
      // **Note:** This function merges passed data with existing values
      withMigrationMixin(migration): { alertmanager+: { zoneAwareReplication+: { migration+: migration } } },
      // topologyKey to use in pod anti-affinity. If unset, no anti-affinity rules are generated. If set, the generated anti-affinity rule makes sure that pods from different zones do not mix. E.g.: topologyKey: 'kubernetes.io/hostname'
      withTopologyKey(topologyKey): { alertmanager+: { zoneAwareReplication+: { topologyKey: topologyKey } } },
      // Zone definitions for alertmanager zones. Note: you have to redefine the whole list to change parts as YAML does not allow to modify parts of a list.
      withZones(zones): { alertmanager+: { zoneAwareReplication+: { zones: if std.isArray(v=zones) then zones else [zones] } } },
      // Zone definitions for alertmanager zones. Note: you have to redefine the whole list to change parts as YAML does not allow to modify parts of a list.
      //
      // **Note:** This function appends passed data to existing values
      withZonesMixin(zones): { alertmanager+: { zoneAwareReplication+: { zones+: if std.isArray(v=zones) then zones else [zones] } } },
      // Helpers to construct a single item of `zones`.
      //
      // Zone definitions for alertmanager zones. Note: you have to redefine the whole list to change parts as YAML does not allow to modify parts of a list.
      zones: {
        // downscaleLeader is an Annotation used by the rollout-operator to coordinate downscaling across zones. Set to the StatefulSet name that should lead downscaling for this component (typically the previous zone). Example: "mimir-alertmanager-zone-a" for zone-b, "mimir-alertmanager-zone-b" for zone-c. If undefined or set to null (the default), this zone won't be designated as a downscale leader.
        withDownscaleLeader(downscaleLeader): { downscaleLeader: downscaleLeader },
        // extraAffinity adds user defined custom affinity rules (merged with generated rules)
        withExtraAffinity(extraAffinity): { extraAffinity: extraAffinity },
        // extraAffinity adds user defined custom affinity rules (merged with generated rules)
        //
        // **Note:** This function merges passed data with existing values
        withExtraAffinityMixin(extraAffinity): { extraAffinity+: extraAffinity },
        withName(name): { name: name },
        // noDownscale adds a label that can be used by the rollout-operator as documented in the rollout-operator repo: https://github.com/grafana/rollout-operator#webhooks
        withNoDownscale(noDownscale): { noDownscale: noDownscale },
        // nodeselector to restrict where pods of this zone can be placed. E.g.: nodeSelector: topology.kubernetes.io/zone: zone-a
        withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
        // Alertmanager data Persistent Volume Storage Class If defined, storageClassName: <storageClass> If set to "-", then use `storageClassName: ""`, which disables dynamic provisioning If undefined or set to null (the default), then fall back to the value of `alertmanager.persistentVolume.storageClass`.
        withStorageClass(storageClass): { storageClass: storageClass },
        // Persistent Volume VolumeAttributesClass for this zone. If undefined or set to null (the default), then fall back to the component `persistentVolume.volumeAttributesClassName`.
        withVolumeAttributesClassName(volumeAttributesClassName): { volumeAttributesClassName: volumeAttributesClassName },
      },
    },
  },
  chunksCache: {
    // Transforms each element using the function f.
    mapExtraContainers(f): { 'chunks-cache'+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { 'chunks-cache'+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { 'chunks-cache'+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { 'chunks-cache'+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { 'chunks-cache'+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapVolumeClaimTemplates(f): { 'chunks-cache'+: { volumeClaimTemplates: std.map(f, super.volumeClaimTemplates) } },
    // Pod Disruption Budget
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { 'chunks-cache'+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    // Service annotations and labels
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { 'chunks-cache'+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { 'chunks-cache'+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { 'chunks-cache'+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { 'chunks-cache'+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { 'chunks-cache'+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withLabels(labels): { 'chunks-cache'+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { 'chunks-cache'+: { service+: { labels+: labels } } },
    },
    // Stateful chunks-cache strategy
    statefulStrategy: {
      // Default: `"RollingUpdate"`
      withType(type): { 'chunks-cache'+: { statefulStrategy+: { type: type } } },
    },
    // Affinity for chunks-cache pods
    withAffinity(affinity): { 'chunks-cache'+: { affinity: affinity } },
    // Affinity for chunks-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { 'chunks-cache'+: { affinity+: affinity } },
    // Amount of memory allocated to chunks-cache for object storage (in MB).
    //
    // Default: `8192`
    withAllocatedMemory(allocatedMemory): { 'chunks-cache'+: { allocatedMemory: allocatedMemory } },
    // Annotations for the chunks-cache pods
    withAnnotations(annotations): { 'chunks-cache'+: { annotations: annotations } },
    // Annotations for the chunks-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { 'chunks-cache'+: { annotations+: annotations } },
    // Maximum number of connections allowed
    //
    // Default: `16384`
    withConnectionLimit(connectionLimit): { 'chunks-cache'+: { connectionLimit: connectionLimit } },
    withDnsConfig(dnsConfig): { 'chunks-cache'+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { 'chunks-cache'+: { dnsConfig+: dnsConfig } },
    // Specifies whether memcached based chunks-cache should be enabled
    //
    // Default: `false`
    withEnabled(enabled): { 'chunks-cache'+: { enabled: enabled } },
    // Additional CLI args for chunks-cache
    withExtraArgs(extraArgs): { 'chunks-cache'+: { extraArgs: extraArgs } },
    // Additional CLI args for chunks-cache
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { 'chunks-cache'+: { extraArgs+: extraArgs } },
    // Additional containers to be added to the chunks-cache pod.
    withExtraContainers(extraContainers): { 'chunks-cache'+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the chunks-cache pod.
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { 'chunks-cache'+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Add extended options for chunks-cache memcached container. The format is the same as for the memcached -o/--extend flag. Example: extraExtendedOptions: 'tls,no_hashexpand'
    //
    // Default: `""`
    withExtraExtendedOptions(extraExtendedOptions): { 'chunks-cache'+: { extraExtendedOptions: extraExtendedOptions } },
    // Additional volume mounts to be added to the chunks-cache pod (applies to both memcached and exporter containers). Example: extraVolumeMounts: - name: extra-volume mountPath: /etc/extra-volume readOnly: true
    withExtraVolumeMounts(extraVolumeMounts): { 'chunks-cache'+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volume mounts to be added to the chunks-cache pod (applies to both memcached and exporter containers). Example: extraVolumeMounts: - name: extra-volume mountPath: /etc/extra-volume readOnly: true
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { 'chunks-cache'+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volumes to be added to the chunks-cache pod (applies to both memcached and exporter containers). Example: extraVolumes: - name: extra-volume secret: secretName: extra-volume-secret
    withExtraVolumes(extraVolumes): { 'chunks-cache'+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Additional volumes to be added to the chunks-cache pod (applies to both memcached and exporter containers). Example: extraVolumes: - name: extra-volume secret: secretName: extra-volume-secret
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { 'chunks-cache'+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra init containers for chunks-cache pods
    withInitContainers(initContainers): { 'chunks-cache'+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Extra init containers for chunks-cache pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { 'chunks-cache'+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Maximum item memory for chunks-cache (in MB).
    //
    // Default: `1`
    withMaxItemMemory(maxItemMemory): { 'chunks-cache'+: { maxItemMemory: maxItemMemory } },
    // How long each pod must be ready for before the next one is started/restarted
    //
    // Default: `60`
    withMinReadySeconds(minReadySeconds): { 'chunks-cache'+: { minReadySeconds: minReadySeconds } },
    // Node selector for chunks-cache pods
    withNodeSelector(nodeSelector): { 'chunks-cache'+: { nodeSelector: nodeSelector } },
    // Node selector for chunks-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { 'chunks-cache'+: { nodeSelector+: nodeSelector } },
    // Annotations for chunks-cache pods
    withPodAnnotations(podAnnotations): { 'chunks-cache'+: { podAnnotations: podAnnotations } },
    // Annotations for chunks-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { 'chunks-cache'+: { podAnnotations+: podAnnotations } },
    // Pod Disruption Budget
    withPodDisruptionBudget(podDisruptionBudget): { 'chunks-cache'+: { podDisruptionBudget: podDisruptionBudget } },
    // Pod Disruption Budget
    //
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { 'chunks-cache'+: { podDisruptionBudget+: podDisruptionBudget } },
    // Labels for chunks-cache pods
    withPodLabels(podLabels): { 'chunks-cache'+: { podLabels: podLabels } },
    // Labels for chunks-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { 'chunks-cache'+: { podLabels+: podLabels } },
    // Management policy for chunks-cache pods
    //
    // Default: `"Parallel"`
    withPodManagementPolicy(podManagementPolicy): { 'chunks-cache'+: { podManagementPolicy: podManagementPolicy } },
    // Port of the chunks-cache service
    //
    // Default: `11211`
    withPort(port): { 'chunks-cache'+: { port: port } },
    // The name of the PriorityClass for chunks-cache pods
    withPriorityClassName(priorityClassName): { 'chunks-cache'+: { priorityClassName: priorityClassName } },
    // Total number of chunks-cache replicas
    //
    // Default: `1`
    withReplicas(replicas): { 'chunks-cache'+: { replicas: replicas } },
    // Resource requests and limits for the chunks-cache By default a safe memory limit will be requested based on allocatedMemory value (floor (* 1.2 allocatedMemory)).
    withResources(resources): { 'chunks-cache'+: { resources: resources } },
    // Number of old ReplicaSets to retain to allow rollback (if not set, the default Kubernetes value is set to 10)
    withRevisionHistoryLimit(revisionHistoryLimit): { 'chunks-cache'+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Service annotations and labels
    withService(service): { 'chunks-cache'+: { service: service } },
    // Service annotations and labels
    //
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { 'chunks-cache'+: { service+: service } },
    // Stateful chunks-cache strategy
    withStatefulStrategy(statefulStrategy): { 'chunks-cache'+: { statefulStrategy: statefulStrategy } },
    // Stateful chunks-cache strategy
    //
    // **Note:** This function merges passed data with existing values
    withStatefulStrategyMixin(statefulStrategy): { 'chunks-cache'+: { statefulStrategy+: statefulStrategy } },
    // Grace period to allow the chunks-cache to shutdown before it is killed
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { 'chunks-cache'+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Tolerations for chunks-cache pods
    withTolerations(tolerations): { 'chunks-cache'+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for chunks-cache pods
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { 'chunks-cache'+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { 'chunks-cache'+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { 'chunks-cache'+: { topologySpreadConstraints+: topologySpreadConstraints } },
    // List of additional PVCs to be created for the chunks-cache statefulset
    withVolumeClaimTemplates(volumeClaimTemplates): { 'chunks-cache'+: { volumeClaimTemplates: if std.isArray(v=volumeClaimTemplates) then volumeClaimTemplates else [volumeClaimTemplates] } },
    // List of additional PVCs to be created for the chunks-cache statefulset
    //
    // **Note:** This function appends passed data to existing values
    withVolumeClaimTemplatesMixin(volumeClaimTemplates): { 'chunks-cache'+: { volumeClaimTemplates+: if std.isArray(v=volumeClaimTemplates) then volumeClaimTemplates else [volumeClaimTemplates] } },
  },
  compactor: {
    // The SecurityContext for compactor containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { compactor+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { compactor+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { compactor+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { compactor+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { compactor+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { compactor+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { compactor+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { compactor+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { compactor+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { compactor+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { compactor+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { compactor+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { compactor+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { compactor+: { tolerations: std.map(f, super.tolerations) } },
    persistentVolume: {
      // Transforms each element using the function f.
      mapAccessModes(f): { compactor+: { persistentVolume+: { accessModes: std.map(f, super.accessModes) } } },
      withAccessModes(accessModes): { compactor+: { persistentVolume+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { compactor+: { persistentVolume+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      withAnnotations(annotations): { compactor+: { persistentVolume+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { compactor+: { persistentVolume+: { annotations+: annotations } } },
      // Enable StatefulSetAutoDeletePVC feature https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/#persistentvolumeclaim-retention
      //
      // Default: `false`
      withEnableRetentionPolicy(enableRetentionPolicy): { compactor+: { persistentVolume+: { enableRetentionPolicy: enableRetentionPolicy } } },
      // Default: `true`
      withEnabled(enabled): { compactor+: { persistentVolume+: { enabled: enabled } } },
      withLabels(labels): { compactor+: { persistentVolume+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { compactor+: { persistentVolume+: { labels+: labels } } },
      // Default: `"storage"`
      withName(name): { compactor+: { persistentVolume+: { name: name } } },
      // Default: `"2Gi"`
      withSize(size): { compactor+: { persistentVolume+: { size: size } } },
      // Default: `""`
      withSubPath(subPath): { compactor+: { persistentVolume+: { subPath: subPath } } },
      // Default: `"Retain"`
      withWhenDeleted(whenDeleted): { compactor+: { persistentVolume+: { whenDeleted: whenDeleted } } },
      // Default: `"Retain"`
      withWhenScaled(whenScaled): { compactor+: { persistentVolume+: { whenScaled: whenScaled } } },
    },
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { compactor+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { compactor+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { compactor+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { compactor+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { compactor+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `60`
      withInitialDelaySeconds(initialDelaySeconds): { compactor+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { compactor+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"512Mi"`
        withMemory(memory): { compactor+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { compactor+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { compactor+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { compactor+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { compactor+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { compactor+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { compactor+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { compactor+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { compactor+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { compactor+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { compactor+: { service+: { labels+: labels } } },
      // Default: `"ClusterIP"`
      withType(type): { compactor+: { service+: { type: type } } },
    },
    strategy: {
      // Default: `"RollingUpdate"`
      withType(type): { compactor+: { strategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { compactor+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { compactor+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { compactor+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    withAffinity(affinity): { compactor+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { compactor+: { affinity+: affinity } },
    withAnnotations(annotations): { compactor+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { compactor+: { annotations+: annotations } },
    // The SecurityContext for compactor containers
    withContainerSecurityContext(containerSecurityContext): { compactor+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for compactor containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { compactor+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { compactor+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { compactor+: { dnsConfig+: dnsConfig } },
    // Whether to render the manifests related to the compactor component.
    //
    // Default: `true`
    withEnabled(enabled): { compactor+: { enabled: enabled } },
    withEnv(env): { compactor+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { compactor+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { compactor+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { compactor+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { compactor+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { compactor+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { compactor+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { compactor+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { compactor+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { compactor+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { compactor+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { compactor+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Allows to override the container image of the compactor component. When set it takes precedence over what is defined in global "image".
    withImage(image): { compactor+: { image: image } },
    withInitContainers(initContainers): { compactor+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { compactor+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withNodeSelector(nodeSelector): { compactor+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { compactor+: { nodeSelector+: nodeSelector } },
    withPersistentVolume(persistentVolume): { compactor+: { persistentVolume: persistentVolume } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeMixin(persistentVolume): { compactor+: { persistentVolume+: persistentVolume } },
    withPodAnnotations(podAnnotations): { compactor+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { compactor+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { compactor+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { compactor+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { compactor+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { compactor+: { podLabels+: podLabels } },
    // Default: `"OrderedReady"`
    withPodManagementPolicy(podManagementPolicy): { compactor+: { podManagementPolicy: podManagementPolicy } },
    // The name of the PriorityClass for compactor pods
    withPriorityClassName(priorityClassName): { compactor+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { compactor+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { compactor+: { readinessProbe+: readinessProbe } },
    // Default: `1`
    withReplicas(replicas): { compactor+: { replicas: replicas } },
    withResources(resources): { compactor+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { compactor+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { compactor+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Optionally set the scheduler for pods of the compactor
    //
    // Default: `""`
    withSchedulerName(schedulerName): { compactor+: { schedulerName: schedulerName } },
    // SecurityContext override for compactor pods
    withSecurityContext(securityContext): { compactor+: { securityContext: securityContext } },
    // SecurityContext override for compactor pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { compactor+: { securityContext+: securityContext } },
    withService(service): { compactor+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { compactor+: { service+: service } },
    withStrategy(strategy): { compactor+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { compactor+: { strategy+: strategy } },
    // Default: `900`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { compactor+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { compactor+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { compactor+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { compactor+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { compactor+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  // Settings for mimir-continuous-test. This continuously writes and reads metrics from Mimir. https://grafana.com/docs/mimir/latest/manage/tools/mimir-continuous-test/
  continuousTest: {
    // Authentication settings of continuous test
    auth: {
      // Bearer token for bearerToken auth (note: can be environment variable from secret attached in extraEnvFrom, e.g. $(TOKEN))
      withBearerToken(bearerToken): { continuous_test+: { auth+: { bearerToken: bearerToken } } },
      // Password for basicAuth auth (note: can be environment variable from secret attached in extraEnvFrom, e.g. $(PASSWORD))
      withPassword(password): { continuous_test+: { auth+: { password: password } } },
      // The tenant to use for tenantId or basicAuth authentication type In case of tenantId authentication, it is injected as the X-Scope-OrgID header on requests. In case of basicAuth, it is set as the username.
      //
      // Default: `"mimir-continuous-test"`
      withTenant(tenant): { continuous_test+: { auth+: { tenant: tenant } } },
      // Type of authentication to use (tenantId, basicAuth, bearerToken)
      //
      // Default: `"tenantId"`
      withType(type): { continuous_test+: { auth+: { type: type } } },
    },
    // The SecurityContext for continuous test containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { continuous_test+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { continuous_test+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { continuous_test+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { continuous_test+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { continuous_test+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { continuous_test+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { continuous_test+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { continuous_test+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { continuous_test+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { continuous_test+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { continuous_test+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { continuous_test+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { continuous_test+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { continuous_test+: { tolerations: std.map(f, super.tolerations) } },
    // Kubernetes resource requests and limits for continuous test
    resources: {
      limits: {
        // Default: `"1Gi"`
        withMemory(memory): { continuous_test+: { resources+: { limits+: { memory: memory } } } },
      },
      requests: {
        // Default: `"1"`
        withCpu(cpu): { continuous_test+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"512Mi"`
        withMemory(memory): { continuous_test+: { resources+: { requests+: { memory: memory } } } },
      },
      withLimits(limits): { continuous_test+: { resources+: { limits: limits } } },
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { continuous_test+: { resources+: { limits+: limits } } },
      withRequests(requests): { continuous_test+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { continuous_test+: { resources+: { requests+: requests } } },
    },
    // Service for monitoring continuous test
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { continuous_test+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { continuous_test+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { continuous_test+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { continuous_test+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { continuous_test+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withLabels(labels): { continuous_test+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { continuous_test+: { service+: { labels+: labels } } },
    },
    // Upgrade strategy for the continuous test Deployment
    strategy: {
      rollingUpdate: {
        // Default: `0`
        withMaxSurge(maxSurge): { continuous_test+: { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `1`
        withMaxUnavailable(maxUnavailable): { continuous_test+: { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { continuous_test+: { strategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { continuous_test+: { strategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { continuous_test+: { strategy+: { type: type } } },
    },
    // Pod affinity settings for the continuous test replicas
    withAffinity(affinity): { continuous_test+: { affinity: affinity } },
    // Pod affinity settings for the continuous test replicas
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { continuous_test+: { affinity+: affinity } },
    // Annotations for the continuous test Deployment
    withAnnotations(annotations): { continuous_test+: { annotations: annotations } },
    // Annotations for the continuous test Deployment
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { continuous_test+: { annotations+: annotations } },
    // Authentication settings of continuous test
    withAuth(auth): { continuous_test+: { auth: auth } },
    // Authentication settings of continuous test
    //
    // **Note:** This function merges passed data with existing values
    withAuthMixin(auth): { continuous_test+: { auth+: auth } },
    // The SecurityContext for continuous test containers
    withContainerSecurityContext(containerSecurityContext): { continuous_test+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for continuous test containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { continuous_test+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { continuous_test+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { continuous_test+: { dnsConfig+: dnsConfig } },
    // Default: `false`
    withEnabled(enabled): { continuous_test+: { enabled: enabled } },
    // Extra environment variables for continuous test containers
    withEnv(env): { continuous_test+: { env: if std.isArray(v=env) then env else [env] } },
    // Extra environment variables for continuous test containers
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { continuous_test+: { env+: if std.isArray(v=env) then env else [env] } },
    // Extra command line arguments for the continuous test container
    withExtraArgs(extraArgs): { continuous_test+: { extraArgs: extraArgs } },
    // Extra command line arguments for the continuous test container
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { continuous_test+: { extraArgs+: extraArgs } },
    // Extra containers for the continuous test Deployment
    withExtraContainers(extraContainers): { continuous_test+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Extra containers for the continuous test Deployment
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { continuous_test+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Extra environment from secret/configmap for continuous test containers
    withExtraEnvFrom(extraEnvFrom): { continuous_test+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Extra environment from secret/configmap for continuous test containers
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { continuous_test+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Extra volume mounts for the continuous test container
    withExtraVolumeMounts(extraVolumeMounts): { continuous_test+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts for the continuous test container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { continuous_test+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes for the continuous test container
    withExtraVolumes(extraVolumes): { continuous_test+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes for the continuous test container
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { continuous_test+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Allows to override the container image of the continuous-test component. When set it takes precedence over what is defined in global "image".
    withImage(image): { continuous_test+: { image: image } },
    // Extra initContainers for the continuous test Deployment
    withInitContainers(initContainers): { continuous_test+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Extra initContainers for the continuous test Deployment
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { continuous_test+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // How far back in the past metrics can be queried at most.
    //
    // Default: `"48h"`
    withMaxQueryAge(maxQueryAge): { continuous_test+: { maxQueryAge: maxQueryAge } },
    // Nodeselector of continuous test replicas
    withNodeSelector(nodeSelector): { continuous_test+: { nodeSelector: nodeSelector } },
    // Nodeselector of continuous test replicas
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { continuous_test+: { nodeSelector+: nodeSelector } },
    // The maximum number of series to write in a single request.
    //
    // Default: `1000`
    withNumSeries(numSeries): { continuous_test+: { numSeries: numSeries } },
    // The name of the PriorityClass for continuous test pods
    withPriorityClassName(priorityClassName): { continuous_test+: { priorityClassName: priorityClassName } },
    // Mimir Read Endpoint to use for querying metrics from your instance. Defaults to mimir.gatewayUrl if not set. Path /prometheus is appended to value.
    withRead(read): { continuous_test+: { read: read } },
    // Number of replicas to start of continuous test
    //
    // Default: `1`
    withReplicas(replicas): { continuous_test+: { replicas: replicas } },
    // Kubernetes resource requests and limits for continuous test
    withResources(resources): { continuous_test+: { resources: resources } },
    // Kubernetes resource requests and limits for continuous test
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { continuous_test+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { continuous_test+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Interval between test runs
    //
    // Default: `"5m"`
    withRunInterval(runInterval): { continuous_test+: { runInterval: runInterval } },
    // Security context for the continuous test Deployment
    withSecurityContext(securityContext): { continuous_test+: { securityContext: securityContext } },
    // Security context for the continuous test Deployment
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { continuous_test+: { securityContext+: securityContext } },
    // Service for monitoring continuous test
    withService(service): { continuous_test+: { service: service } },
    // Service for monitoring continuous test
    //
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { continuous_test+: { service+: service } },
    // Upgrade strategy for the continuous test Deployment
    withStrategy(strategy): { continuous_test+: { strategy: strategy } },
    // Upgrade strategy for the continuous test Deployment
    //
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { continuous_test+: { strategy+: strategy } },
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { continuous_test+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { continuous_test+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { continuous_test+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Mimir Write Endpoint to use for writing metrics to your instance. Defaults to mimir.gatewayUrl if not set.
    withWrite(write): { continuous_test+: { write: write } },
  },
  distributor: {
    // The SecurityContext for distributor containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { distributor+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { distributor+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { distributor+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { distributor+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { distributor+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { distributor+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { distributor+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    kedaAutoscaling: {
      behavior: {
        scaleDown: {
          // Transforms each element using the function f.
          mapPolicies(f): { distributor+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies: std.map(f, super.policies) } } } } },
          // Helpers to construct a single item of `policies`.
          policies: {
            // Default: `600`
            withPeriodSeconds(periodSeconds): { periodSeconds: periodSeconds },
            // Default: `"Percent"`
            withType(type): { type: type },
            // Default: `10`
            withValue(value): { value: value },
          },
          withPolicies(policies): { distributor+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies: if std.isArray(v=policies) then policies else [policies] } } } } },
          // **Note:** This function appends passed data to existing values
          withPoliciesMixin(policies): { distributor+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies+: if std.isArray(v=policies) then policies else [policies] } } } } },
        },
        withScaleDown(scaleDown): { distributor+: { kedaAutoscaling+: { behavior+: { scaleDown: scaleDown } } } },
        // **Note:** This function merges passed data with existing values
        withScaleDownMixin(scaleDown): { distributor+: { kedaAutoscaling+: { behavior+: { scaleDown+: scaleDown } } } },
      },
      withBehavior(behavior): { distributor+: { kedaAutoscaling+: { behavior: behavior } } },
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { distributor+: { kedaAutoscaling+: { behavior+: behavior } } },
      // Default: `false`
      withEnabled(enabled): { distributor+: { kedaAutoscaling+: { enabled: enabled } } },
      // Default: `10`
      withMaxReplicaCount(maxReplicaCount): { distributor+: { kedaAutoscaling+: { maxReplicaCount: maxReplicaCount } } },
      // Default: `1`
      withMinReplicaCount(minReplicaCount): { distributor+: { kedaAutoscaling+: { minReplicaCount: minReplicaCount } } },
      // preserveReplicas gives you the option to migrate from non-autoscaled to autoscaled deployments without losing replicas. When set to true, the replica fields in the component will be left intact. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
      //
      // Default: `false`
      withPreserveReplicas(preserveReplicas): { distributor+: { kedaAutoscaling+: { preserveReplicas: preserveReplicas } } },
      // Target CPU utilization percentage for KEDA autoscaling. This controls the headroom each pod has compared to its current usage. targetting lower percentages overprovisions the containers, so they can handle bursts of traffic and tolerate failures without waiting to scale out.
      //
      // Default: `100`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { distributor+: { kedaAutoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // Target memory utilization percentage for KEDA autoscaling. This controls the headroom each pod has compared to its current usage. targetting lower percentages overprovisions the containers, so they can handle bursts of traffic and tolerate failures without waiting to scale out.
      //
      // Default: `100`
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { distributor+: { kedaAutoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { distributor+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { distributor+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { distributor+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { distributor+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { distributor+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { distributor+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { distributor+: { tolerations: std.map(f, super.tolerations) } },
    persistence: {
      withSubPath(subPath): { distributor+: { persistence+: { subPath: subPath } } },
    },
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { distributor+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { distributor+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { distributor+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { distributor+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { distributor+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `45`
      withInitialDelaySeconds(initialDelaySeconds): { distributor+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { distributor+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"512Mi"`
        withMemory(memory): { distributor+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { distributor+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { distributor+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { distributor+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { distributor+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { distributor+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { distributor+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { distributor+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { distributor+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { distributor+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { distributor+: { service+: { labels+: labels } } },
      // https://kubernetes.io/docs/concepts/services-networking/service/#traffic-distribution
      //
      // Default: `""`
      withTrafficDistribution(trafficDistribution): { distributor+: { service+: { trafficDistribution: trafficDistribution } } },
      // Default: `"ClusterIP"`
      withType(type): { distributor+: { service+: { type: type } } },
    },
    strategy: {
      rollingUpdate: {
        // Default: `"15%"`
        withMaxSurge(maxSurge): { distributor+: { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `0`
        withMaxUnavailable(maxUnavailable): { distributor+: { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { distributor+: { strategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { distributor+: { strategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { distributor+: { strategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { distributor+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { distributor+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { distributor+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    withAffinity(affinity): { distributor+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { distributor+: { affinity+: affinity } },
    withAnnotations(annotations): { distributor+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { distributor+: { annotations+: annotations } },
    // The SecurityContext for distributor containers
    withContainerSecurityContext(containerSecurityContext): { distributor+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for distributor containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { distributor+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { distributor+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { distributor+: { dnsConfig+: dnsConfig } },
    // Whether to render the manifests related to the distributor component.
    //
    // Default: `true`
    withEnabled(enabled): { distributor+: { enabled: enabled } },
    withEnv(env): { distributor+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { distributor+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { distributor+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { distributor+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { distributor+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { distributor+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { distributor+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { distributor+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { distributor+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { distributor+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { distributor+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { distributor+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Allows to override the container image of the distributor component. When set it takes precedence over what is defined in global "image".
    withImage(image): { distributor+: { image: image } },
    withInitContainers(initContainers): { distributor+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { distributor+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    withKedaAutoscaling(kedaAutoscaling): { distributor+: { kedaAutoscaling: kedaAutoscaling } },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    //
    // **Note:** This function merges passed data with existing values
    withKedaAutoscalingMixin(kedaAutoscaling): { distributor+: { kedaAutoscaling+: kedaAutoscaling } },
    withNodeSelector(nodeSelector): { distributor+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { distributor+: { nodeSelector+: nodeSelector } },
    withPersistence(persistence): { distributor+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { distributor+: { persistence+: persistence } },
    withPodAnnotations(podAnnotations): { distributor+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { distributor+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { distributor+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { distributor+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { distributor+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { distributor+: { podLabels+: podLabels } },
    // The name of the PriorityClass for distributor pods
    withPriorityClassName(priorityClassName): { distributor+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { distributor+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { distributor+: { readinessProbe+: readinessProbe } },
    // Default: `1`
    withReplicas(replicas): { distributor+: { replicas: replicas } },
    withResources(resources): { distributor+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { distributor+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { distributor+: { revisionHistoryLimit: revisionHistoryLimit } },
    // SecurityContext override for distributor pods
    withSecurityContext(securityContext): { distributor+: { securityContext: securityContext } },
    // SecurityContext override for distributor pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { distributor+: { securityContext+: securityContext } },
    withService(service): { distributor+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { distributor+: { service+: service } },
    withStrategy(strategy): { distributor+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { distributor+: { strategy+: strategy } },
    // Default: `100`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { distributor+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { distributor+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { distributor+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { distributor+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { distributor+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  // An nginx reverse proxy deployment that is meant to receive traffic for Mimir.
  gateway: {
    // HorizontalPodAutoscaler
    autoscaling: {
      // Default: `false`
      withEnabled(enabled): { gateway+: { autoscaling+: { enabled: enabled } } },
      // Default: `3`
      withMaxReplicas(maxReplicas): { gateway+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Default: `1`
      withMinReplicas(minReplicas): { gateway+: { autoscaling+: { minReplicas: minReplicas } } },
      // Target CPU utilization percentage for nginx HPA. This controls the averageUtilization value for the HPA. Setting it to null disables the CPU utilization autoscaling.
      //
      // Default: `70`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { gateway+: { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // Target memory utilization percentage for nginx HPA. This controls the averageUtilization value for the HPA. Setting it to null disables the memory utilization autoscaling.
      //
      // Default: `70`
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { gateway+: { autoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    // The SecurityContext for gateway containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { gateway+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { gateway+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { gateway+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { gateway+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { gateway+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { gateway+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { gateway+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    ingress: {
      // Helpers to construct a single item of `hosts`.
      //
      // Hosts configuration for the Ingress
      hosts: {
        // Transforms each element using the function f.
        mapPaths(f): { paths: std.map(f, super.paths) },
        // Helpers to construct a single item of `paths`.
        paths: {
          // Default: `"/"`
          withPath(path): { path: path },
        },
        // Default: `"{{ .Release.Name }}.mimir.example.com"`
        withHost(host): { host: host },
        withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
        // **Note:** This function appends passed data to existing values
        withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
      },
      // Transforms each element using the function f.
      mapHosts(f): { gateway+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { gateway+: { ingress+: { tls: std.map(f, super.tls) } } },
      // Helpers to construct a single item of `tls`.
      //
      // TLS configuration for the nginx ingress
      tls: {
        // Transforms each element using the function f.
        mapHosts(f): { hosts: std.map(f, super.hosts) },
        // Hosts included in the tls certificate. Passed through the `tpl` function to allow templating.
        withHosts(hosts): { hosts: if std.isArray(v=hosts) then hosts else [hosts] },
        // Hosts included in the tls certificate. Passed through the `tpl` function to allow templating.
        //
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { hosts+: if std.isArray(v=hosts) then hosts else [hosts] },
        // Default: `"mimir-tls"`
        withSecretName(secretName): { secretName: secretName },
      },
      // Annotations for the Ingress
      withAnnotations(annotations): { gateway+: { ingress+: { annotations: annotations } } },
      // Annotations for the Ingress
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { gateway+: { ingress+: { annotations+: annotations } } },
      // Default: `false`
      withEnabled(enabled): { gateway+: { ingress+: { enabled: enabled } } },
      // Hosts configuration for the Ingress
      withHosts(hosts): { gateway+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // Hosts configuration for the Ingress
      //
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { gateway+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // Ingress Class Name. MAY be required for Kubernetes versions >= 1.18
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { gateway+: { ingress+: { ingressClassName: ingressClassName } } },
      // Labels for the Ingress
      withLabels(labels): { gateway+: { ingress+: { labels: labels } } },
      // Labels for the Ingress
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { gateway+: { ingress+: { labels+: labels } } },
      // Overrides the name of the Ingress. By using the same name as the nginx gateway Ingress, Helm will not delete the Ingress Resource. Instead, it will update the existing one in place. If left as an empty string, a name is generated.
      //
      // Default: `""`
      withNameOverride(nameOverride): { gateway+: { ingress+: { nameOverride: nameOverride } } },
      // TLS configuration for the nginx ingress
      withTls(tls): { gateway+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // TLS configuration for the nginx ingress
      //
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { gateway+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { gateway+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { gateway+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { gateway+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { gateway+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { gateway+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { gateway+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { gateway+: { tolerations: std.map(f, super.tolerations) } },
    nginx: {
      // Basic auth configuration
      basicAuth: {
        // Enables basic authentication for nginx
        //
        // Default: `false`
        withEnabled(enabled): { gateway+: { nginx+: { basicAuth+: { enabled: enabled } } } },
        // Name of an existing basic auth secret to use instead of gateway.nginx.basicAuth.htpasswd. Must contain '.htpasswd' key
        withExistingSecret(existingSecret): { gateway+: { nginx+: { basicAuth+: { existingSecret: existingSecret } } } },
        // Uses the specified username and password to compute a htpasswd using Sprig's `htpasswd` function. The value is templated using `tpl`. Override this to use a custom htpasswd, e.g. in case the default causes high CPU load.
        //
        // Default: `"{{ htpasswd (required \"'gateway.nginx.basicAuth.username' is required\" .Values.gateway.nginx.basicAuth.username) (req...`
        withHtpasswd(htpasswd): { gateway+: { nginx+: { basicAuth+: { htpasswd: htpasswd } } } },
        // The basic auth password for nginx
        withPassword(password): { gateway+: { nginx+: { basicAuth+: { password: password } } } },
        // The basic auth username for nginx
        withUsername(username): { gateway+: { nginx+: { basicAuth+: { username: username } } } },
      },
      config: {
        // Enables NGINX access logs
        //
        // Default: `true`
        withAccessLogEnabled(accessLogEnabled): { gateway+: { nginx+: { config+: { accessLogEnabled: accessLogEnabled } } } },
        // Allow to set client_max_body_size in the nginx configuration
        //
        // Default: `"540M"`
        withClientMaxBodySize(clientMaxBodySize): { gateway+: { nginx+: { config+: { clientMaxBodySize: clientMaxBodySize } } } },
        // Configures whether or not NGINX bind IPv6
        //
        // Default: `true`
        withEnableIPv6(enableIPv6): { gateway+: { nginx+: { config+: { enableIPv6: enableIPv6 } } } },
        // Sets the log level of the NGINX error log. One of `debug`, `info`, `notice`, `warn`, `error`, `crit`, `alert`, or `emerg`
        //
        // Default: `"error"`
        withErrorLogLevel(errorLogLevel): { gateway+: { nginx+: { config+: { errorLogLevel: errorLogLevel } } } },
        // Config file contents for Nginx. Passed through the `tpl` function to allow templating.
        //
        // Default: `"worker_processes  5;  ## Default: 1\nerror_log  /dev/stderr {{ .Values.gateway.nginx.config.errorLogLevel }};\npid     ...`
        withFile(file): { gateway+: { nginx+: { config+: { file: file } } } },
        // Allows appending custom configuration to the http block
        //
        // Default: `""`
        withHttpSnippet(httpSnippet): { gateway+: { nginx+: { config+: { httpSnippet: httpSnippet } } } },
        // NGINX log format
        //
        // Default: `"main '$remote_addr - $remote_user [$time_local]  $status '\n        '\"$request\" $body_bytes_sent \"$http_referer\" '\...`
        withLogFormat(logFormat): { gateway+: { nginx+: { config+: { logFormat: logFormat } } } },
        // Allows to set a custom resolver
        withResolver(resolver): { gateway+: { nginx+: { config+: { resolver: resolver } } } },
        // Allows appending custom configuration to the server block
        //
        // Default: `""`
        withServerSnippet(serverSnippet): { gateway+: { nginx+: { config+: { serverSnippet: serverSnippet } } } },
      },
      // Image for the nginx. pullPolicy and optional pullSecrets are set in toplevel 'image' section, not here.
      image: {
        // The Docker registry for nginx image
        //
        // Default: `"docker.io"`
        withRegistry(registry): { gateway+: { nginx+: { image+: { registry: registry } } } },
        // The nginx image repository
        //
        // Default: `"nginxinc/nginx-unprivileged"`
        withRepository(repository): { gateway+: { nginx+: { image+: { repository: repository } } } },
        // The nginx image tag
        //
        // Default: `"1.29-alpine"`
        withTag(tag): { gateway+: { nginx+: { image+: { tag: tag } } } },
      },
      // Basic auth configuration
      withBasicAuth(basicAuth): { gateway+: { nginx+: { basicAuth: basicAuth } } },
      // Basic auth configuration
      //
      // **Note:** This function merges passed data with existing values
      withBasicAuthMixin(basicAuth): { gateway+: { nginx+: { basicAuth+: basicAuth } } },
      withConfig(config): { gateway+: { nginx+: { config: config } } },
      // **Note:** This function merges passed data with existing values
      withConfigMixin(config): { gateway+: { nginx+: { config+: config } } },
      // Image for the nginx. pullPolicy and optional pullSecrets are set in toplevel 'image' section, not here.
      withImage(image): { gateway+: { nginx+: { image: image } } },
      // Image for the nginx. pullPolicy and optional pullSecrets are set in toplevel 'image' section, not here.
      //
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { gateway+: { nginx+: { image+: image } } },
      // Enable logging of 2xx and 3xx HTTP requests
      //
      // Default: `true`
      withVerboseLogging(verboseLogging): { gateway+: { nginx+: { verboseLogging: verboseLogging } } },
    },
    // PodDisruptionBudget https://kubernetes.io/docs/tasks/run-application/configure-pdb/
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { gateway+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { gateway+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { gateway+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { gateway+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { gateway+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `15`
      withInitialDelaySeconds(initialDelaySeconds): { gateway+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { gateway+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // OpenShift Route configuration
    route: {
      tls: {
        // More details about TLS configuration and termination types: https://docs.openshift.com/container-platform/3.11/architecture/networking/routes.html#secured-routes For OpenShift 4: https://docs.openshift.com/container-platform/4.11/networking/routes/secured-routes.html
        //
        // Default: `"edge"`
        withTermination(termination): { gateway+: { route+: { tls+: { termination: termination } } } },
      },
      // Annotations for the Route
      withAnnotations(annotations): { gateway+: { route+: { annotations: annotations } } },
      // Annotations for the Route
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { gateway+: { route+: { annotations+: annotations } } },
      // Default: `false`
      withEnabled(enabled): { gateway+: { route+: { enabled: enabled } } },
      // Passed through the `tpl` function to allow templating.
      //
      // Default: `"{{ .Release.Name }}.mimir.example.com"`
      withHost(host): { gateway+: { route+: { host: host } } },
      withTls(tls): { gateway+: { route+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { gateway+: { route+: { tls+: tls } } },
    },
    // Gateway Service configuration
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { gateway+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      // Annotations for the Service
      withAnnotations(annotations): { gateway+: { service+: { annotations: annotations } } },
      // Annotations for the Service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { gateway+: { service+: { annotations+: annotations } } },
      // ClusterIP of the Service
      withClusterIP(clusterIP): { gateway+: { service+: { clusterIP: clusterIP } } },
      withExtraPorts(extraPorts): { gateway+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { gateway+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { gateway+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      // Labels for the Service
      withLabels(labels): { gateway+: { service+: { labels: labels } } },
      // Labels for the Service
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { gateway+: { service+: { labels+: labels } } },
      // DEPRECATED Legacy compatibility port, set to 'null' to disable
      //
      // Default: `8080`
      withLegacyPort(legacyPort): { gateway+: { service+: { legacyPort: legacyPort } } },
      // Load balancer IP address if service type is LoadBalancer
      withLoadBalancerIP(loadBalancerIP): { gateway+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Overrides the name of the Service. By using the same name as the nginx gateway Service, Helm will not delete the Service Resource. Instead, it will update the existing one in place. If left as an empty string, a name is generated.
      //
      // Default: `""`
      withNameOverride(nameOverride): { gateway+: { service+: { nameOverride: nameOverride } } },
      // Node port if service type is NodePort
      withNodePort(nodePort): { gateway+: { service+: { nodePort: nodePort } } },
      // Port on which the Service listens
      //
      // Default: `80`
      withPort(port): { gateway+: { service+: { port: port } } },
      // https://kubernetes.io/docs/concepts/services-networking/service/#traffic-distribution
      //
      // Default: `""`
      withTrafficDistribution(trafficDistribution): { gateway+: { service+: { trafficDistribution: trafficDistribution } } },
      // Type of the Service
      //
      // Default: `"ClusterIP"`
      withType(type): { gateway+: { service+: { type: type } } },
    },
    // Deployment strategy. See `kubectl explain deployment.spec.strategy` for more, ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy
    strategy: {
      rollingUpdate: {
        // Default: `"15%"`
        withMaxSurge(maxSurge): { gateway+: { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `0`
        withMaxUnavailable(maxUnavailable): { gateway+: { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { gateway+: { strategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { gateway+: { strategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { gateway+: { strategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { gateway+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { gateway+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { gateway+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    withAffinity(affinity): { gateway+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { gateway+: { affinity+: affinity } },
    withAnnotations(annotations): { gateway+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { gateway+: { annotations+: annotations } },
    // HorizontalPodAutoscaler
    withAutoscaling(autoscaling): { gateway+: { autoscaling: autoscaling } },
    // HorizontalPodAutoscaler
    //
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { gateway+: { autoscaling+: autoscaling } },
    // The SecurityContext for gateway containers
    withContainerSecurityContext(containerSecurityContext): { gateway+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for gateway containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { gateway+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { gateway+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { gateway+: { dnsConfig+: dnsConfig } },
    // Whether to render the manifests related to the gateway component.
    //
    // Default: `true`
    withEnabled(enabled): { gateway+: { enabled: enabled } },
    // Environment variables to add to the Pods. https://kubernetes.io/docs/tasks/inject-data-application/define-environment-variable-container/
    withEnv(env): { gateway+: { env: if std.isArray(v=env) then env else [env] } },
    // Environment variables to add to the Pods. https://kubernetes.io/docs/tasks/inject-data-application/define-environment-variable-container/
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { gateway+: { env+: if std.isArray(v=env) then env else [env] } },
    // Additional CLI args for the container
    withExtraArgs(extraArgs): { gateway+: { extraArgs: extraArgs } },
    // Additional CLI args for the container
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { gateway+: { extraArgs+: extraArgs } },
    // Additional containers to be added to the Pods.
    withExtraContainers(extraContainers): { gateway+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the Pods.
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { gateway+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Environment variables from secrets or configmaps to add to the Pods.
    withExtraEnvFrom(extraEnvFrom): { gateway+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Environment variables from secrets or configmaps to add to the Pods.
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { gateway+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Volume mounts to add to the Pods
    withExtraVolumeMounts(extraVolumeMounts): { gateway+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Volume mounts to add to the Pods
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { gateway+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Volumes to add to the Pods
    withExtraVolumes(extraVolumes): { gateway+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Volumes to add to the Pods
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { gateway+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withIngress(ingress): { gateway+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { gateway+: { ingress+: ingress } },
    // Init containers https://kubernetes.io/docs/concepts/workloads/pods/init-containers/
    withInitContainers(initContainers): { gateway+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Init containers https://kubernetes.io/docs/concepts/workloads/pods/init-containers/
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { gateway+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withNginx(nginx): { gateway+: { nginx: nginx } },
    // **Note:** This function merges passed data with existing values
    withNginxMixin(nginx): { gateway+: { nginx+: nginx } },
    // Node selector for Deployment Pods
    withNodeSelector(nodeSelector): { gateway+: { nodeSelector: nodeSelector } },
    // Node selector for Deployment Pods
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { gateway+: { nodeSelector+: nodeSelector } },
    // Annotations Deployment Pods
    withPodAnnotations(podAnnotations): { gateway+: { podAnnotations: podAnnotations } },
    // Annotations Deployment Pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { gateway+: { podAnnotations+: podAnnotations } },
    // PodDisruptionBudget https://kubernetes.io/docs/tasks/run-application/configure-pdb/
    withPodDisruptionBudget(podDisruptionBudget): { gateway+: { podDisruptionBudget: podDisruptionBudget } },
    // PodDisruptionBudget https://kubernetes.io/docs/tasks/run-application/configure-pdb/
    //
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { gateway+: { podDisruptionBudget+: podDisruptionBudget } },
    // Labels for Deployment Pods
    withPodLabels(podLabels): { gateway+: { podLabels: podLabels } },
    // Labels for Deployment Pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { gateway+: { podLabels+: podLabels } },
    // The name of the PriorityClass
    withPriorityClassName(priorityClassName): { gateway+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { gateway+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { gateway+: { readinessProbe+: readinessProbe } },
    // Number of replicas for the Deployment
    //
    // Default: `1`
    withReplicas(replicas): { gateway+: { replicas: replicas } },
    // Resource requests and limits for the container
    withResources(resources): { gateway+: { resources: resources } },
    // Resource requests and limits for the container
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { gateway+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { gateway+: { revisionHistoryLimit: revisionHistoryLimit } },
    // OpenShift Route configuration
    withRoute(route): { gateway+: { route: route } },
    // OpenShift Route configuration
    //
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { gateway+: { route+: route } },
    // SecurityContext override for gateway pods
    withSecurityContext(securityContext): { gateway+: { securityContext: securityContext } },
    // SecurityContext override for gateway pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { gateway+: { securityContext+: securityContext } },
    // Gateway Service configuration
    withService(service): { gateway+: { service: service } },
    // Gateway Service configuration
    //
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { gateway+: { service+: service } },
    // Deployment strategy. See `kubectl explain deployment.spec.strategy` for more, ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy
    withStrategy(strategy): { gateway+: { strategy: strategy } },
    // Deployment strategy. See `kubectl explain deployment.spec.strategy` for more, ref: https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy
    //
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { gateway+: { strategy+: strategy } },
    // Grace period to allow the gateway container to shut down before it is killed
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { gateway+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Tolerations for Deployment Pods
    withTolerations(tolerations): { gateway+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for Deployment Pods
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { gateway+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { gateway+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { gateway+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  global: {
    // Transforms each element using the function f.
    mapExtraEnv(f): { global+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { global+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { global+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { global+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Default: `"cluster.local."`
    withClusterDomain(clusterDomain): { global+: { clusterDomain: clusterDomain } },
    withDnsConfig(dnsConfig): { global+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { global+: { dnsConfig+: dnsConfig } },
    // Default: `"kube-system"`
    withDnsNamespace(dnsNamespace): { global+: { dnsNamespace: dnsNamespace } },
    // Definitions to set up nginx resolver
    //
    // Default: `"kube-dns"`
    withDnsService(dnsService): { global+: { dnsService: dnsService } },
    // Common environment variables to add to all pods directly managed by this chart. scope: alertmanager, compactor, continuous-test, distributor, gateway, ingester, memcached, nginx, overrides-exporter, querier, query-frontend, query-scheduler, ruler, store-gateway, smoke-test
    withExtraEnv(extraEnv): { global+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Common source of environment injections to add to all pods directly managed by this chart. scope: alertmanager, compactor, continuous-test, distributor, gateway, ingester, memcached, nginx, overrides-exporter, querier, query-frontend, query-scheduler, ruler, store-gateway, smoke-test For example to inject values from a Secret, use: extraEnvFrom: - secretRef: name: mysecret
    withExtraEnvFrom(extraEnvFrom): { global+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Common source of environment injections to add to all pods directly managed by this chart. scope: alertmanager, compactor, continuous-test, distributor, gateway, ingester, memcached, nginx, overrides-exporter, querier, query-frontend, query-scheduler, ruler, store-gateway, smoke-test For example to inject values from a Secret, use: extraEnvFrom: - secretRef: name: mysecret
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { global+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Common environment variables to add to all pods directly managed by this chart. scope: alertmanager, compactor, continuous-test, distributor, gateway, ingester, memcached, nginx, overrides-exporter, querier, query-frontend, query-scheduler, ruler, store-gateway, smoke-test
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { global+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // Common mount points to add to all pods directly managed by this chart. scope: alertmanager, compactor, continuous-test, distributor, gateway, ingester, memcached, nginx, overrides-exporter, querier, query-frontend, query-scheduler, ruler, store-gateway, smoke-test
    withExtraVolumeMounts(extraVolumeMounts): { global+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Common mount points to add to all pods directly managed by this chart. scope: alertmanager, compactor, continuous-test, distributor, gateway, ingester, memcached, nginx, overrides-exporter, querier, query-frontend, query-scheduler, ruler, store-gateway, smoke-test
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { global+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Common volumes to add to all pods directly managed by this chart. scope: alertmanager, compactor, continuous-test, distributor, gateway, ingester, memcached, nginx, overrides-exporter, querier, query-frontend, query-scheduler, ruler, store-gateway, smoke-test
    withExtraVolumes(extraVolumes): { global+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Common volumes to add to all pods directly managed by this chart. scope: alertmanager, compactor, continuous-test, distributor, gateway, ingester, memcached, nginx, overrides-exporter, querier, query-frontend, query-scheduler, ruler, store-gateway, smoke-test
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { global+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Pod annotations for all pods directly managed by this chart. Usable for example to associate a version to 'global.extraEnv' and 'global.extraEnvFrom' and trigger a restart of the affected services. scope: alertmanager, compactor, distributor, gateway, ingester, memcached, nginx, overrides-exporter, querier, query-frontend, query-scheduler, ruler, store-gateway
    withPodAnnotations(podAnnotations): { global+: { podAnnotations: podAnnotations } },
    // Pod annotations for all pods directly managed by this chart. Usable for example to associate a version to 'global.extraEnv' and 'global.extraEnvFrom' and trigger a restart of the affected services. scope: alertmanager, compactor, distributor, gateway, ingester, memcached, nginx, overrides-exporter, querier, query-frontend, query-scheduler, ruler, store-gateway
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { global+: { podAnnotations+: podAnnotations } },
    // Pod labels for all pods directly managed by this chart. scope: alertmanager, compactor, distributor, gateway, ingester, memcached, nginx, overrides-exporter, querier, query-frontend, query-scheduler, ruler, store-gateway
    withPodLabels(podLabels): { global+: { podLabels: podLabels } },
    // Pod labels for all pods directly managed by this chart. scope: alertmanager, compactor, distributor, gateway, ingester, memcached, nginx, overrides-exporter, querier, query-frontend, query-scheduler, ruler, store-gateway
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { global+: { podLabels+: podLabels } },
  },
  gossipRing: {
    service: {
      withAnnotations(annotations): { gossip_ring+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { gossip_ring+: { service+: { annotations+: annotations } } },
    },
    withService(service): { gossip_ring+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { gossip_ring+: { service+: service } },
  },
  // Values exposed by the [Grafana agent-operator chart](https://github.com/grafana/helm-charts/blob/main/charts/agent-operator/values.yaml)
  grafanaAgentOperator: {
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { 'grafana-agent-operator'+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { 'grafana-agent-operator'+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { 'grafana-agent-operator'+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { 'grafana-agent-operator'+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { 'grafana-agent-operator'+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { 'grafana-agent-operator'+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { 'grafana-agent-operator'+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    podSecurityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { 'grafana-agent-operator'+: { podSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `10001`
      withFsGroup(fsGroup): { 'grafana-agent-operator'+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Default: `10001`
      withRunAsGroup(runAsGroup): { 'grafana-agent-operator'+: { podSecurityContext+: { runAsGroup: runAsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { 'grafana-agent-operator'+: { podSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `10001`
      withRunAsUser(runAsUser): { 'grafana-agent-operator'+: { podSecurityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { 'grafana-agent-operator'+: { podSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { 'grafana-agent-operator'+: { podSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    withContainerSecurityContext(containerSecurityContext): { 'grafana-agent-operator'+: { containerSecurityContext: containerSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { 'grafana-agent-operator'+: { containerSecurityContext+: containerSecurityContext } },
    withPodSecurityContext(podSecurityContext): { 'grafana-agent-operator'+: { podSecurityContext: podSecurityContext } },
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { 'grafana-agent-operator'+: { podSecurityContext+: podSecurityContext } },
  },
  image: {
    // Container pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Grafana Mimir container image repository
    //
    // Default: `"docker.io/grafana/mimir"`
    withRepository(repository): { image+: { repository: repository } },
  },
  indexCache: {
    // Transforms each element using the function f.
    mapExtraContainers(f): { 'index-cache'+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { 'index-cache'+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { 'index-cache'+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { 'index-cache'+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { 'index-cache'+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapVolumeClaimTemplates(f): { 'index-cache'+: { volumeClaimTemplates: std.map(f, super.volumeClaimTemplates) } },
    // Pod Disruption Budget
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { 'index-cache'+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    // Service annotations and labels
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { 'index-cache'+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { 'index-cache'+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { 'index-cache'+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { 'index-cache'+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { 'index-cache'+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withLabels(labels): { 'index-cache'+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { 'index-cache'+: { service+: { labels+: labels } } },
    },
    // Stateful index-cache strategy
    statefulStrategy: {
      // Default: `"RollingUpdate"`
      withType(type): { 'index-cache'+: { statefulStrategy+: { type: type } } },
    },
    // Affinity for index-cache pods
    withAffinity(affinity): { 'index-cache'+: { affinity: affinity } },
    // Affinity for index-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { 'index-cache'+: { affinity+: affinity } },
    // Amount of memory allocated to index-cache for object storage (in MB).
    //
    // Default: `2048`
    withAllocatedMemory(allocatedMemory): { 'index-cache'+: { allocatedMemory: allocatedMemory } },
    // Annotations for the index-cache pods
    withAnnotations(annotations): { 'index-cache'+: { annotations: annotations } },
    // Annotations for the index-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { 'index-cache'+: { annotations+: annotations } },
    // Maximum number of connections allowed
    //
    // Default: `16384`
    withConnectionLimit(connectionLimit): { 'index-cache'+: { connectionLimit: connectionLimit } },
    withDnsConfig(dnsConfig): { 'index-cache'+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { 'index-cache'+: { dnsConfig+: dnsConfig } },
    // Specifies whether memcached based index-cache should be enabled
    //
    // Default: `false`
    withEnabled(enabled): { 'index-cache'+: { enabled: enabled } },
    // Additional CLI args for index-cache
    withExtraArgs(extraArgs): { 'index-cache'+: { extraArgs: extraArgs } },
    // Additional CLI args for index-cache
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { 'index-cache'+: { extraArgs+: extraArgs } },
    // Additional containers to be added to the index-cache pod.
    withExtraContainers(extraContainers): { 'index-cache'+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the index-cache pod.
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { 'index-cache'+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Add extended options for index-cache memcached container. The format is the same as for the memcached -o/--extend flag. Example: extraExtendedOptions: 'tls,modern,track_sizes'
    //
    // Default: `""`
    withExtraExtendedOptions(extraExtendedOptions): { 'index-cache'+: { extraExtendedOptions: extraExtendedOptions } },
    // Additional volume mounts to be added to the index-cache pod (applies to both memcached and exporter containers). Example: extraVolumeMounts: - name: extra-volume mountPath: /etc/extra-volume readOnly: true
    withExtraVolumeMounts(extraVolumeMounts): { 'index-cache'+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volume mounts to be added to the index-cache pod (applies to both memcached and exporter containers). Example: extraVolumeMounts: - name: extra-volume mountPath: /etc/extra-volume readOnly: true
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { 'index-cache'+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volumes to be added to the index-cache pod (applies to both memcached and exporter containers). Example: extraVolumes: - name: extra-volume secret: secretName: extra-volume-secret
    withExtraVolumes(extraVolumes): { 'index-cache'+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Additional volumes to be added to the index-cache pod (applies to both memcached and exporter containers). Example: extraVolumes: - name: extra-volume secret: secretName: extra-volume-secret
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { 'index-cache'+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra init containers for index-cache pods
    withInitContainers(initContainers): { 'index-cache'+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Extra init containers for index-cache pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { 'index-cache'+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Maximum item index-cache for memcached (in MB).
    //
    // Default: `5`
    withMaxItemMemory(maxItemMemory): { 'index-cache'+: { maxItemMemory: maxItemMemory } },
    // How long each pod must be ready for before the next one is started/restarted
    //
    // Default: `60`
    withMinReadySeconds(minReadySeconds): { 'index-cache'+: { minReadySeconds: minReadySeconds } },
    // Node selector for index-cache pods
    withNodeSelector(nodeSelector): { 'index-cache'+: { nodeSelector: nodeSelector } },
    // Node selector for index-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { 'index-cache'+: { nodeSelector+: nodeSelector } },
    // Annotations for index-cache pods
    withPodAnnotations(podAnnotations): { 'index-cache'+: { podAnnotations: podAnnotations } },
    // Annotations for index-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { 'index-cache'+: { podAnnotations+: podAnnotations } },
    // Pod Disruption Budget
    withPodDisruptionBudget(podDisruptionBudget): { 'index-cache'+: { podDisruptionBudget: podDisruptionBudget } },
    // Pod Disruption Budget
    //
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { 'index-cache'+: { podDisruptionBudget+: podDisruptionBudget } },
    // Labels for index-cache pods
    withPodLabels(podLabels): { 'index-cache'+: { podLabels: podLabels } },
    // Labels for index-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { 'index-cache'+: { podLabels+: podLabels } },
    // Management policy for index-cache pods
    //
    // Default: `"Parallel"`
    withPodManagementPolicy(podManagementPolicy): { 'index-cache'+: { podManagementPolicy: podManagementPolicy } },
    // Port of the index-cache service
    //
    // Default: `11211`
    withPort(port): { 'index-cache'+: { port: port } },
    // The name of the PriorityClass for index-cache pods
    withPriorityClassName(priorityClassName): { 'index-cache'+: { priorityClassName: priorityClassName } },
    // Total number of index-cache replicas
    //
    // Default: `1`
    withReplicas(replicas): { 'index-cache'+: { replicas: replicas } },
    // Resource requests and limits for the index-cache By default a safe memory limit will be requested based on allocatedMemory value (floor (* 1.2 allocatedMemory)).
    withResources(resources): { 'index-cache'+: { resources: resources } },
    // Number of old ReplicaSets to retain to allow rollback (if not set, the default Kubernetes value is set to 10)
    withRevisionHistoryLimit(revisionHistoryLimit): { 'index-cache'+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Service annotations and labels
    withService(service): { 'index-cache'+: { service: service } },
    // Service annotations and labels
    //
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { 'index-cache'+: { service+: service } },
    // Stateful index-cache strategy
    withStatefulStrategy(statefulStrategy): { 'index-cache'+: { statefulStrategy: statefulStrategy } },
    // Stateful index-cache strategy
    //
    // **Note:** This function merges passed data with existing values
    withStatefulStrategyMixin(statefulStrategy): { 'index-cache'+: { statefulStrategy+: statefulStrategy } },
    // Grace period to allow the index-cache to shutdown before it is killed
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { 'index-cache'+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Tolerations for index-cache pods
    withTolerations(tolerations): { 'index-cache'+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for index-cache pods
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { 'index-cache'+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { 'index-cache'+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { 'index-cache'+: { topologySpreadConstraints+: topologySpreadConstraints } },
    // List of additional PVCs to be created for the index-cache statefulset
    withVolumeClaimTemplates(volumeClaimTemplates): { 'index-cache'+: { volumeClaimTemplates: if std.isArray(v=volumeClaimTemplates) then volumeClaimTemplates else [volumeClaimTemplates] } },
    // List of additional PVCs to be created for the index-cache statefulset
    //
    // **Note:** This function appends passed data to existing values
    withVolumeClaimTemplatesMixin(volumeClaimTemplates): { 'index-cache'+: { volumeClaimTemplates+: if std.isArray(v=volumeClaimTemplates) then volumeClaimTemplates else [volumeClaimTemplates] } },
  },
  ingester: {
    // The SecurityContext for ingester containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { ingester+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { ingester+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { ingester+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { ingester+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { ingester+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { ingester+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { ingester+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { ingester+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { ingester+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { ingester+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { ingester+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { ingester+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { ingester+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { ingester+: { tolerations: std.map(f, super.tolerations) } },
    persistentVolume: {
      // Transforms each element using the function f.
      mapAccessModes(f): { ingester+: { persistentVolume+: { accessModes: std.map(f, super.accessModes) } } },
      withAccessModes(accessModes): { ingester+: { persistentVolume+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { ingester+: { persistentVolume+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      withAnnotations(annotations): { ingester+: { persistentVolume+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ingester+: { persistentVolume+: { annotations+: annotations } } },
      // Enable StatefulSetAutoDeletePVC feature https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/#persistentvolumeclaim-retention
      //
      // Default: `false`
      withEnableRetentionPolicy(enableRetentionPolicy): { ingester+: { persistentVolume+: { enableRetentionPolicy: enableRetentionPolicy } } },
      // Default: `true`
      withEnabled(enabled): { ingester+: { persistentVolume+: { enabled: enabled } } },
      withLabels(labels): { ingester+: { persistentVolume+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { ingester+: { persistentVolume+: { labels+: labels } } },
      // Default: `"storage"`
      withName(name): { ingester+: { persistentVolume+: { name: name } } },
      // Default: `"2Gi"`
      withSize(size): { ingester+: { persistentVolume+: { size: size } } },
      // Default: `""`
      withSubPath(subPath): { ingester+: { persistentVolume+: { subPath: subPath } } },
      // Default: `"Retain"`
      withWhenDeleted(whenDeleted): { ingester+: { persistentVolume+: { whenDeleted: whenDeleted } } },
      // Default: `"Retain"`
      withWhenScaled(whenScaled): { ingester+: { persistentVolume+: { whenScaled: whenScaled } } },
    },
    // Pod Disruption Budget for ingester, this will be applied across availability zones to prevent losing redundancy
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { ingester+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { ingester+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { ingester+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { ingester+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { ingester+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `60`
      withInitialDelaySeconds(initialDelaySeconds): { ingester+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { ingester+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"512Mi"`
        withMemory(memory): { ingester+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { ingester+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { ingester+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { ingester+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { ingester+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ingester+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { ingester+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { ingester+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { ingester+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { ingester+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { ingester+: { service+: { labels+: labels } } },
      // https://kubernetes.io/docs/concepts/services-networking/service/#traffic-distribution Note: This service is only used for admin endpoints like TSDB statistics, not for write or read path traffic.
      //
      // Default: `""`
      withTrafficDistribution(trafficDistribution): { ingester+: { service+: { trafficDistribution: trafficDistribution } } },
      // Default: `"ClusterIP"`
      withType(type): { ingester+: { service+: { type: type } } },
    },
    statefulSet: {
      // Default: `true`
      withEnabled(enabled): { ingester+: { statefulSet+: { enabled: enabled } } },
    },
    // updateStrategy of the ingester statefulset. This is ignored when ingester.zoneAwareReplication.enabled=true.
    statefulStrategy: {
      // Default: `"RollingUpdate"`
      withType(type): { ingester+: { statefulStrategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services. It is recommended to replace this with requiredDuringSchedulingIgnoredDuringExecution podAntiAffinity rules when deploying to production.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { ingester+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { ingester+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { ingester+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    // Pod affinity settings for the ingester. This is ignored when ingester.zoneAwareReplication.enabled=true.
    withAffinity(affinity): { ingester+: { affinity: affinity } },
    // Pod affinity settings for the ingester. This is ignored when ingester.zoneAwareReplication.enabled=true.
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { ingester+: { affinity+: affinity } },
    withAnnotations(annotations): { ingester+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingester+: { annotations+: annotations } },
    // The SecurityContext for ingester containers
    withContainerSecurityContext(containerSecurityContext): { ingester+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for ingester containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { ingester+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { ingester+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { ingester+: { dnsConfig+: dnsConfig } },
    // Whether to render the manifests related to the ingester component.
    //
    // Default: `true`
    withEnabled(enabled): { ingester+: { enabled: enabled } },
    withEnv(env): { ingester+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { ingester+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { ingester+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { ingester+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { ingester+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { ingester+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { ingester+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { ingester+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { ingester+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { ingester+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { ingester+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { ingester+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Allows to override the container image of the ingester component. When set it takes precedence over what is defined in global "image".
    withImage(image): { ingester+: { image: image } },
    withInitContainers(initContainers): { ingester+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { ingester+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withLivenessProbe(livenessProbe): { ingester+: { livenessProbe: livenessProbe } },
    // NodeSelector to pin ingester pods to certain set of nodes. This is ignored when ingester.zoneAwareReplication.enabled=true.
    withNodeSelector(nodeSelector): { ingester+: { nodeSelector: nodeSelector } },
    // NodeSelector to pin ingester pods to certain set of nodes. This is ignored when ingester.zoneAwareReplication.enabled=true.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { ingester+: { nodeSelector+: nodeSelector } },
    withPersistentVolume(persistentVolume): { ingester+: { persistentVolume: persistentVolume } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeMixin(persistentVolume): { ingester+: { persistentVolume+: persistentVolume } },
    withPodAnnotations(podAnnotations): { ingester+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { ingester+: { podAnnotations+: podAnnotations } },
    // Pod Disruption Budget for ingester, this will be applied across availability zones to prevent losing redundancy
    withPodDisruptionBudget(podDisruptionBudget): { ingester+: { podDisruptionBudget: podDisruptionBudget } },
    // Pod Disruption Budget for ingester, this will be applied across availability zones to prevent losing redundancy
    //
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { ingester+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { ingester+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { ingester+: { podLabels+: podLabels } },
    // Default: `"Parallel"`
    withPodManagementPolicy(podManagementPolicy): { ingester+: { podManagementPolicy: podManagementPolicy } },
    // The name of the PriorityClass for ingester pods
    withPriorityClassName(priorityClassName): { ingester+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { ingester+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { ingester+: { readinessProbe+: readinessProbe } },
    // Total number of replicas for the ingester across all availability zones If ingester.zoneAwareReplication.enabled=false, this number is taken as is. Otherwise each zone starts `ceil(replicas / number_of_zones)` number of pods. E.g. if 'replicas' is set to 4 and there are 3 zones, then 4/3=1.33 and after rounding up it means 2 pods per zone are started.
    //
    // Default: `3`
    withReplicas(replicas): { ingester+: { replicas: replicas } },
    withResources(resources): { ingester+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { ingester+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { ingester+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Optionally set the scheduler for pods of the ingester
    //
    // Default: `""`
    withSchedulerName(schedulerName): { ingester+: { schedulerName: schedulerName } },
    // SecurityContext override for ingester pods
    withSecurityContext(securityContext): { ingester+: { securityContext: securityContext } },
    // SecurityContext override for ingester pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { ingester+: { securityContext+: securityContext } },
    withService(service): { ingester+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { ingester+: { service+: service } },
    withStatefulSet(statefulSet): { ingester+: { statefulSet: statefulSet } },
    // **Note:** This function merges passed data with existing values
    withStatefulSetMixin(statefulSet): { ingester+: { statefulSet+: statefulSet } },
    // updateStrategy of the ingester statefulset. This is ignored when ingester.zoneAwareReplication.enabled=true.
    withStatefulStrategy(statefulStrategy): { ingester+: { statefulStrategy: statefulStrategy } },
    // updateStrategy of the ingester statefulset. This is ignored when ingester.zoneAwareReplication.enabled=true.
    //
    // **Note:** This function merges passed data with existing values
    withStatefulStrategyMixin(statefulStrategy): { ingester+: { statefulStrategy+: statefulStrategy } },
    // Default: `1200`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { ingester+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { ingester+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { ingester+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services. It is recommended to replace this with requiredDuringSchedulingIgnoredDuringExecution podAntiAffinity rules when deploying to production.
    withTopologySpreadConstraints(topologySpreadConstraints): { ingester+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services. It is recommended to replace this with requiredDuringSchedulingIgnoredDuringExecution podAntiAffinity rules when deploying to production.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { ingester+: { topologySpreadConstraints+: topologySpreadConstraints } },
    // Options to configure zone-aware replication for ingester Example configuration with full geographical redundancy: rollout_operator: enabled: true ingester: zoneAwareReplication: enabled: true topologyKey: 'kubernetes.io/hostname'  # This generates default anti-affinity rules zones:  # Zone list has to be fully redefined for modification. Update with you actual zones or skip to use logical zones only. - name: zone-a nodeSelector: topology.kubernetes.io/zone: us-central1-a storageClass: storage-class-us-central1-a prepareDownscale: true - name: zone-b nodeSelector: topology.kubernetes.io/zone: us-central1-b storageClass: storage-class-us-central1-b prepareDownscale: true - name: zone-c nodeSelector: topology.kubernetes.io/zone: us-central1-c storageClass: storage-class-us-central1-c prepareDownscale: true
    withZoneAwareReplication(zoneAwareReplication): { ingester+: { zoneAwareReplication: zoneAwareReplication } },
    // Options to configure zone-aware replication for ingester Example configuration with full geographical redundancy: rollout_operator: enabled: true ingester: zoneAwareReplication: enabled: true topologyKey: 'kubernetes.io/hostname'  # This generates default anti-affinity rules zones:  # Zone list has to be fully redefined for modification. Update with you actual zones or skip to use logical zones only. - name: zone-a nodeSelector: topology.kubernetes.io/zone: us-central1-a storageClass: storage-class-us-central1-a prepareDownscale: true - name: zone-b nodeSelector: topology.kubernetes.io/zone: us-central1-b storageClass: storage-class-us-central1-b prepareDownscale: true - name: zone-c nodeSelector: topology.kubernetes.io/zone: us-central1-c storageClass: storage-class-us-central1-c prepareDownscale: true
    //
    // **Note:** This function merges passed data with existing values
    withZoneAwareReplicationMixin(zoneAwareReplication): { ingester+: { zoneAwareReplication+: zoneAwareReplication } },
    // Options to configure zone-aware replication for ingester Example configuration with full geographical redundancy: rollout_operator: enabled: true ingester: zoneAwareReplication: enabled: true topologyKey: 'kubernetes.io/hostname'  # This generates default anti-affinity rules zones:  # Zone list has to be fully redefined for modification. Update with you actual zones or skip to use logical zones only. - name: zone-a nodeSelector: topology.kubernetes.io/zone: us-central1-a storageClass: storage-class-us-central1-a prepareDownscale: true - name: zone-b nodeSelector: topology.kubernetes.io/zone: us-central1-b storageClass: storage-class-us-central1-b prepareDownscale: true - name: zone-c nodeSelector: topology.kubernetes.io/zone: us-central1-c storageClass: storage-class-us-central1-c prepareDownscale: true
    zoneAwareReplication: {
      // Transforms each element using the function f.
      mapZones(f): { ingester+: { zoneAwareReplication+: { zones: std.map(f, super.zones) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapZonesByName(name, transformFunc): { ingester+: { zoneAwareReplication+: { zones: [if c.name == name then transformFunc(c) else c for c in super.zones] } } },
      // Auxiliary values for migration, see https://grafana.com/docs/helm-charts/mimir-distributed/latest/migration-guides/migrate-from-single-zone-with-helm/
      migration: {
        // Indicate if migration is ongoing for multi zone ingester
        //
        // Default: `false`
        withEnabled(enabled): { ingester+: { zoneAwareReplication+: { migration+: { enabled: enabled } } } },
        // Exclude default zone on write path
        //
        // Default: `false`
        withExcludeDefaultZone(excludeDefaultZone): { ingester+: { zoneAwareReplication+: { migration+: { excludeDefaultZone: excludeDefaultZone } } } },
        // Enable zone-awareness, read path only
        //
        // Default: `false`
        withReadPath(readPath): { ingester+: { zoneAwareReplication+: { migration+: { readPath: readPath } } } },
        // Total number of replicas to start in availability zones when migration is enabled
        //
        // Default: `0`
        withReplicas(replicas): { ingester+: { zoneAwareReplication+: { migration+: { replicas: replicas } } } },
        // Scale default zone ingesters to 0
        //
        // Default: `false`
        withScaleDownDefaultZone(scaleDownDefaultZone): { ingester+: { zoneAwareReplication+: { migration+: { scaleDownDefaultZone: scaleDownDefaultZone } } } },
        // Enable zone-awareness, write path only
        //
        // Default: `false`
        withWritePath(writePath): { ingester+: { zoneAwareReplication+: { migration+: { writePath: writePath } } } },
      },
      // When true and zone-aware replication is enabled, automatically set the -ingest-storage.kafka.client-rack flag on each ingester zone to its zone name. This enables Kafka rack-aware consumption so that ingesters prefer reading from Kafka replicas in the same availability zone, reducing cross-AZ traffic. Set to false if you want to manage client-rack manually via extraArgs.
      //
      // Default: `true`
      withAutoIngestStorageClientRack(autoIngestStorageClientRack): { ingester+: { zoneAwareReplication+: { autoIngestStorageClientRack: autoIngestStorageClientRack } } },
      // Enable zone-aware replication for ingester
      //
      // Default: `true`
      withEnabled(enabled): { ingester+: { zoneAwareReplication+: { enabled: enabled } } },
      // Maximum number of ingesters that can be unavailable per zone during rollout
      //
      // Default: `50`
      withMaxUnavailable(maxUnavailable): { ingester+: { zoneAwareReplication+: { maxUnavailable: maxUnavailable } } },
      // Auxiliary values for migration, see https://grafana.com/docs/helm-charts/mimir-distributed/latest/migration-guides/migrate-from-single-zone-with-helm/
      withMigration(migration): { ingester+: { zoneAwareReplication+: { migration: migration } } },
      // Auxiliary values for migration, see https://grafana.com/docs/helm-charts/mimir-distributed/latest/migration-guides/migrate-from-single-zone-with-helm/
      //
      // **Note:** This function merges passed data with existing values
      withMigrationMixin(migration): { ingester+: { zoneAwareReplication+: { migration+: migration } } },
      // Minimum time for the rollout operator to wait between ingester zone down scales
      //
      // Default: `"12h"`
      withMinTimeBetweenZonesDownscale(minTimeBetweenZonesDownscale): { ingester+: { zoneAwareReplication+: { minTimeBetweenZonesDownscale: minTimeBetweenZonesDownscale } } },
      // topologyKey to use in pod anti-affinity. If unset, no anti-affinity rules are generated. If set, the generated anti-affinity rule makes sure that pods from different zones do not mix. E.g.: topologyKey: 'kubernetes.io/hostname'
      withTopologyKey(topologyKey): { ingester+: { zoneAwareReplication+: { topologyKey: topologyKey } } },
      // Zone definitions for ingester zones. Note: you have to redefine the whole list to change parts as YAML does not allow to modify parts of a list. When ingest storage is enabled, 2 zones are sufficient since Kafka handles replication. 3 zones are required for classic (non-ingest-storage) architecture.
      withZones(zones): { ingester+: { zoneAwareReplication+: { zones: if std.isArray(v=zones) then zones else [zones] } } },
      // Zone definitions for ingester zones. Note: you have to redefine the whole list to change parts as YAML does not allow to modify parts of a list. When ingest storage is enabled, 2 zones are sufficient since Kafka handles replication. 3 zones are required for classic (non-ingest-storage) architecture.
      //
      // **Note:** This function appends passed data to existing values
      withZonesMixin(zones): { ingester+: { zoneAwareReplication+: { zones+: if std.isArray(v=zones) then zones else [zones] } } },
      // Helpers to construct a single item of `zones`.
      //
      // Zone definitions for ingester zones. Note: you have to redefine the whole list to change parts as YAML does not allow to modify parts of a list. When ingest storage is enabled, 2 zones are sufficient since Kafka handles replication. 3 zones are required for classic (non-ingest-storage) architecture.
      zones: {
        // downscaleLeader is an Annotation used by the rollout-operator to coordinate downscaling across zones. Set to the StatefulSet name that should lead downscaling for this component (typically the previous zone). Example: "mimir-ingester-zone-a" for zone-b, "mimir-ingester-zone-b" for zone-c. If undefined or set to null (the default), the previous zone in alphabetical order becomes the leader, but only if both zones set prepareDownscale and rollout_operator.webhooks.enabled is true. Otherwise each zone scales independently. An explicitly set leader is always used. Without the prepare-downscale webhook, this zone then copies the leader's replicas immediately.
        withDownscaleLeader(downscaleLeader): { downscaleLeader: downscaleLeader },
        // extraAffinity adds user defined custom affinity rules (merged with generated rules)
        withExtraAffinity(extraAffinity): { extraAffinity: extraAffinity },
        // extraAffinity adds user defined custom affinity rules (merged with generated rules)
        //
        // **Note:** This function merges passed data with existing values
        withExtraAffinityMixin(extraAffinity): { extraAffinity+: extraAffinity },
        withName(name): { name: name },
        // noDownscale adds a label that can be used by the rollout-operator as documented in the rollout-operator repo: https://github.com/grafana/rollout-operator#webhooks
        withNoDownscale(noDownscale): { noDownscale: noDownscale },
        // nodeselector to restrict where pods of this zone can be placed. E.g.: nodeSelector: topology.kubernetes.io/zone: zone-a
        withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
        // prepareDownscale adds labels and annotations for the rollout-operator to prepare downscaling: https://github.com/grafana/rollout-operator#how-scaling-up-and-down-works
        withPrepareDownscale(prepareDownscale): { prepareDownscale: prepareDownscale },
        // Ingester data Persistent Volume Storage Class If defined, storageClassName: <storageClass> If set to "-", then use `storageClassName: ""`, which disables dynamic provisioning If undefined or set to null (the default), then fall back to the value of `ingester.persistentVolume.storageClass`.
        withStorageClass(storageClass): { storageClass: storageClass },
        // Persistent Volume VolumeAttributesClass for this zone. If undefined or set to null (the default), then fall back to the component `persistentVolume.volumeAttributesClassName`.
        withVolumeAttributesClassName(volumeAttributesClassName): { volumeAttributesClassName: volumeAttributesClassName },
      },
    },
  },
  // Use either this ingress or the gateway, but not both at once. If you enable this, make sure to disable the gateway's ingress.
  ingress: {
    // Transforms each element using the function f.
    mapHosts(f): { ingress+: { hosts: std.map(f, super.hosts) } },
    paths: {
      // Helpers to construct a single item of `alertmanager`.
      alertmanager: {
        withPath(path): { path: path },
      },
      // Helpers to construct a single item of `compactor`.
      compactor: {
        // Default: `"/api/v1/upload/block/"`
        withPath(path): { path: path },
      },
      // Helpers to construct a single item of `distributor`.
      distributor: {
        withPath(path): { path: path },
      },
      // Transforms each element using the function f.
      mapAlertmanager(f): { ingress+: { paths+: { alertmanager: std.map(f, super.alertmanager) } } },
      // Transforms each element using the function f.
      mapCompactor(f): { ingress+: { paths+: { compactor: std.map(f, super.compactor) } } },
      // Transforms each element using the function f.
      mapDistributor(f): { ingress+: { paths+: { distributor: std.map(f, super.distributor) } } },
      // Transforms each element using the function f.
      mapQueryFrontend(f): { ingress+: { paths+: { 'query-frontend': std.map(f, super['query-frontend']) } } },
      // Transforms each element using the function f.
      mapRuler(f): { ingress+: { paths+: { ruler: std.map(f, super.ruler) } } },
      // Helpers to construct a single item of `query-frontend`.
      queryFrontend: {
        withPath(path): { path: path },
      },
      // Helpers to construct a single item of `ruler`.
      ruler: {
        withPath(path): { path: path },
      },
      withAlertmanager(alertmanager): { ingress+: { paths+: { alertmanager: if std.isArray(v=alertmanager) then alertmanager else [alertmanager] } } },
      // **Note:** This function appends passed data to existing values
      withAlertmanagerMixin(alertmanager): { ingress+: { paths+: { alertmanager+: if std.isArray(v=alertmanager) then alertmanager else [alertmanager] } } },
      withCompactor(compactor): { ingress+: { paths+: { compactor: if std.isArray(v=compactor) then compactor else [compactor] } } },
      // **Note:** This function appends passed data to existing values
      withCompactorMixin(compactor): { ingress+: { paths+: { compactor+: if std.isArray(v=compactor) then compactor else [compactor] } } },
      withDistributor(distributor): { ingress+: { paths+: { distributor: if std.isArray(v=distributor) then distributor else [distributor] } } },
      // **Note:** This function appends passed data to existing values
      withDistributorMixin(distributor): { ingress+: { paths+: { distributor+: if std.isArray(v=distributor) then distributor else [distributor] } } },
      withQueryFrontend(queryFrontend): { ingress+: { paths+: { 'query-frontend': if std.isArray(v=queryFrontend) then queryFrontend else [queryFrontend] } } },
      // **Note:** This function appends passed data to existing values
      withQueryFrontendMixin(queryFrontend): { ingress+: { paths+: { 'query-frontend'+: if std.isArray(v=queryFrontend) then queryFrontend else [queryFrontend] } } },
      withRuler(ruler): { ingress+: { paths+: { ruler: if std.isArray(v=ruler) then ruler else [ruler] } } },
      // **Note:** This function appends passed data to existing values
      withRulerMixin(ruler): { ingress+: { paths+: { ruler+: if std.isArray(v=ruler) then ruler else [ruler] } } },
    },
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    withHosts(hosts): { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } },
    // **Note:** This function appends passed data to existing values
    withHostsMixin(hosts): { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } },
    withPaths(paths): { ingress+: { paths: paths } },
    // **Note:** This function merges passed data with existing values
    withPathsMixin(paths): { ingress+: { paths+: paths } },
  },
  kafka: {
    // Container security context for Kafka containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { kafka+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { kafka+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { kafka+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { kafka+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { kafka+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { kafka+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { kafka+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    image: {
      // The container image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { kafka+: { image+: { pullPolicy: pullPolicy } } },
      // The container image registry
      //
      // Default: `"docker.io"`
      withRegistry(registry): { kafka+: { image+: { registry: registry } } },
      // The container image repository
      //
      // Default: `"apache/kafka-native"`
      withRepository(repository): { kafka+: { image+: { repository: repository } } },
      // The container image tag
      //
      // Default: `"4.1.0"`
      withTag(tag): { kafka+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { kafka+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { kafka+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapTolerations(f): { kafka+: { tolerations: std.map(f, super.tolerations) } },
    // Kafka persistence configuration
    persistence: {
      withEmptyDir(emptyDir): { kafka+: { persistence+: { emptyDir: emptyDir } } },
      // **Note:** This function merges passed data with existing values
      withEmptyDirMixin(emptyDir): { kafka+: { persistence+: { emptyDir+: emptyDir } } },
      // Default: `true`
      withEnabled(enabled): { kafka+: { persistence+: { enabled: enabled } } },
      // Default: `"5Gi"`
      withSize(size): { kafka+: { persistence+: { size: size } } },
      // Default: `""`
      withStorageClassName(storageClassName): { kafka+: { persistence+: { storageClassName: storageClassName } } },
    },
    // Pod Disruption Budget
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { kafka+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    // Resource requests and limits for Kafka
    resources: {
      requests: {
        // Default: `1`
        withCpu(cpu): { kafka+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"1Gi"`
        withMemory(memory): { kafka+: { resources+: { requests+: { memory: memory } } } },
      },
      withLimits(limits): { kafka+: { resources+: { limits: limits } } },
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { kafka+: { resources+: { limits+: limits } } },
      withRequests(requests): { kafka+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { kafka+: { resources+: { requests+: requests } } },
    },
    // Security context for Kafka pods
    securityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { kafka+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `1001`
      withFsGroup(fsGroup): { kafka+: { securityContext+: { fsGroup: fsGroup } } },
      // Default: `1001`
      withRunAsGroup(runAsGroup): { kafka+: { securityContext+: { runAsGroup: runAsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { kafka+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `1001`
      withRunAsUser(runAsUser): { kafka+: { securityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { kafka+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { kafka+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    // Kafka service port
    service: {
      // Service annotations
      withAnnotations(annotations): { kafka+: { service+: { annotations: annotations } } },
      // Service annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { kafka+: { service+: { annotations+: annotations } } },
      // Default: `9093`
      withControllerPort(controllerPort): { kafka+: { service+: { controllerPort: controllerPort } } },
      // Service labels
      withLabels(labels): { kafka+: { service+: { labels: labels } } },
      // Service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { kafka+: { service+: { labels+: labels } } },
      // Default: `9092`
      withPort(port): { kafka+: { service+: { port: port } } },
      // Service type
      //
      // Default: `"ClusterIP"`
      withType(type): { kafka+: { service+: { type: type } } },
    },
    // Affinity for Kafka pods
    withAffinity(affinity): { kafka+: { affinity: affinity } },
    // Affinity for Kafka pods
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { kafka+: { affinity+: affinity } },
    // Container security context for Kafka containers
    withContainerSecurityContext(containerSecurityContext): { kafka+: { containerSecurityContext: containerSecurityContext } },
    // Container security context for Kafka containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { kafka+: { containerSecurityContext+: containerSecurityContext } },
    // DNS configuration for Kafka pods
    withDnsConfig(dnsConfig): { kafka+: { dnsConfig: dnsConfig } },
    // DNS configuration for Kafka pods
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { kafka+: { dnsConfig+: dnsConfig } },
    // Enable Kafka for ingest-storage architecture
    //
    // Default: `true`
    withEnabled(enabled): { kafka+: { enabled: enabled } },
    // Additional environment variables for Kafka. Entries are merged by name into the default Kafka env vars, following the same pattern as other chart components. A user-provided entry with the same name as a default overrides the default in-place (preserving list order).
    withEnv(env): { kafka+: { env: if std.isArray(v=env) then env else [env] } },
    // Additional environment variables for Kafka. Entries are merged by name into the default Kafka env vars, following the same pattern as other chart components. A user-provided entry with the same name as a default overrides the default in-place (preserving list order).
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { kafka+: { env+: if std.isArray(v=env) then env else [env] } },
    // Additional environment variables from secrets or configmaps
    withExtraEnvFrom(extraEnvFrom): { kafka+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Additional environment variables from secrets or configmaps
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { kafka+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withImage(image): { kafka+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { kafka+: { image+: image } },
    // Kafka log retention period in hours
    //
    // Default: `24`
    withLogRetentionHours(logRetentionHours): { kafka+: { logRetentionHours: logRetentionHours } },
    // Node selector for Kafka pods
    withNodeSelector(nodeSelector): { kafka+: { nodeSelector: nodeSelector } },
    // Node selector for Kafka pods
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { kafka+: { nodeSelector+: nodeSelector } },
    // Kafka persistence configuration
    withPersistence(persistence): { kafka+: { persistence: persistence } },
    // Kafka persistence configuration
    //
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { kafka+: { persistence+: persistence } },
    // Annotations for Kafka pods
    withPodAnnotations(podAnnotations): { kafka+: { podAnnotations: podAnnotations } },
    // Annotations for Kafka pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { kafka+: { podAnnotations+: podAnnotations } },
    // Pod Disruption Budget
    withPodDisruptionBudget(podDisruptionBudget): { kafka+: { podDisruptionBudget: podDisruptionBudget } },
    // Pod Disruption Budget
    //
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { kafka+: { podDisruptionBudget+: podDisruptionBudget } },
    // Labels for Kafka pods
    withPodLabels(podLabels): { kafka+: { podLabels: podLabels } },
    // Labels for Kafka pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { kafka+: { podLabels+: podLabels } },
    // The name of the PriorityClass for Kafka pods
    withPriorityClassName(priorityClassName): { kafka+: { priorityClassName: priorityClassName } },
    // Resource requests and limits for Kafka
    withResources(resources): { kafka+: { resources: resources } },
    // Resource requests and limits for Kafka
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { kafka+: { resources+: resources } },
    // Security context for Kafka pods
    withSecurityContext(securityContext): { kafka+: { securityContext: securityContext } },
    // Security context for Kafka pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { kafka+: { securityContext+: securityContext } },
    // Kafka service port
    withService(service): { kafka+: { service: service } },
    // Kafka service port
    //
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { kafka+: { service+: service } },
    // Grace period to allow Kafka to shutdown before it is killed
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { kafka+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Tolerations for Kafka pods
    withTolerations(tolerations): { kafka+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for Kafka pods
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { kafka+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  // KEDA Autoscaling configuration
  kedaAutoscaling: {
    authentication: {
      // Transforms each element using the function f.
      mapSecretTargetRef(f): { kedaAutoscaling+: { authentication+: { secretTargetRef: std.map(f, super.secretTargetRef) } } },
      // Default: `""`
      withAuthModes(authModes): { kedaAutoscaling+: { authentication+: { authModes: authModes } } },
      // Default: `false`
      withEnabled(enabled): { kedaAutoscaling+: { authentication+: { enabled: enabled } } },
      withSecretTargetRef(secretTargetRef): { kedaAutoscaling+: { authentication+: { secretTargetRef: if std.isArray(v=secretTargetRef) then secretTargetRef else [secretTargetRef] } } },
      // **Note:** This function appends passed data to existing values
      withSecretTargetRefMixin(secretTargetRef): { kedaAutoscaling+: { authentication+: { secretTargetRef+: if std.isArray(v=secretTargetRef) then secretTargetRef else [secretTargetRef] } } },
    },
    // KEDA fallback configuration. This section specifies fallback options when the scaler fails to get metrics from the source. For more information, refer to the [KEDA ScaledObject specification](https://keda.sh/docs/2.18/reference/scaledobject-spec/).
    fallback: {
      // Enable fallback behavior when the scaler fails to get metrics.
      //
      // Default: `false`
      withEnabled(enabled): { kedaAutoscaling+: { fallback+: { enabled: enabled } } },
    },
    withAuthentication(authentication): { kedaAutoscaling+: { authentication: authentication } },
    // **Note:** This function merges passed data with existing values
    withAuthenticationMixin(authentication): { kedaAutoscaling+: { authentication+: authentication } },
    withCustomHeaders(customHeaders): { kedaAutoscaling+: { customHeaders: customHeaders } },
    // **Note:** This function merges passed data with existing values
    withCustomHeadersMixin(customHeaders): { kedaAutoscaling+: { customHeaders+: customHeaders } },
    // KEDA fallback configuration. This section specifies fallback options when the scaler fails to get metrics from the source. For more information, refer to the [KEDA ScaledObject specification](https://keda.sh/docs/2.18/reference/scaledobject-spec/).
    withFallback(fallback): { kedaAutoscaling+: { fallback: fallback } },
    // KEDA fallback configuration. This section specifies fallback options when the scaler fails to get metrics from the source. For more information, refer to the [KEDA ScaledObject specification](https://keda.sh/docs/2.18/reference/scaledobject-spec/).
    //
    // **Note:** This function merges passed data with existing values
    withFallbackMixin(fallback): { kedaAutoscaling+: { fallback+: fallback } },
    // Default: `true`
    withIgnoreNullValues(ignoreNullValues): { kedaAutoscaling+: { ignoreNullValues: ignoreNullValues } },
    // Default: `10`
    withPollingInterval(pollingInterval): { kedaAutoscaling+: { pollingInterval: pollingInterval } },
    // A Prometheus-compatible URL. Cadvisor and Mimir metrics for the Mimir pods are expected in this server. For more information on the required metrics see [Monitor system health](https://grafana.com/docs/helm-charts/mimir-distributed/latest/run-production-environment-with-helm/monitor-system-health/). If empty, the helm chart uses the metamonitoring URL from metaMonitoring.grafanaAgent.metrics.remote.url. If that is empty, then the Mimir cluster is used.
    //
    // Default: `""`
    withPrometheusAddress(prometheusAddress): { kedaAutoscaling+: { prometheusAddress: prometheusAddress } },
    withToPromQLLabelSelector(toPromQLLabelSelector): { kedaAutoscaling+: { toPromQLLabelSelector: toPromQLLabelSelector } },
    // Default: `false`
    withUnsafeSsl(unsafeSsl): { kedaAutoscaling+: { unsafeSsl: unsafeSsl } },
  },
  // Transforms each element using the function f.
  mapExtraObjects(f): { extraObjects: std.map(f, super.extraObjects) },
  memcached: {
    // The SecurityContext for memcached containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { memcached+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { memcached+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { memcached+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { memcached+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { memcached+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { memcached+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { memcached+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    image: {
      // Memcached Docker image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { memcached+: { image+: { pullPolicy: pullPolicy } } },
      // Memcached Docker image repository
      //
      // Default: `"memcached"`
      withRepository(repository): { memcached+: { image+: { repository: repository } } },
      // Memcached Docker image tag
      //
      // Default: `"1.6.39-alpine"`
      withTag(tag): { memcached+: { image+: { tag: tag } } },
    },
    // The SecurityContext for memcached containers
    withContainerSecurityContext(containerSecurityContext): { memcached+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for memcached containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { memcached+: { containerSecurityContext+: containerSecurityContext } },
    withImage(image): { memcached+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { memcached+: { image+: image } },
    // The SecurityContext override for memcached pods
    withPodSecurityContext(podSecurityContext): { memcached+: { podSecurityContext: podSecurityContext } },
    // The SecurityContext override for memcached pods
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { memcached+: { podSecurityContext+: podSecurityContext } },
    // The name of the PriorityClass for memcached pods
    withPriorityClassName(priorityClassName): { memcached+: { priorityClassName: priorityClassName } },
  },
  memcachedExporter: {
    // The SecurityContext for memcached exporter containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { memcachedExporter+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { memcachedExporter+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { memcachedExporter+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { memcachedExporter+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { memcachedExporter+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { memcachedExporter+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { memcachedExporter+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    image: {
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { memcachedExporter+: { image+: { pullPolicy: pullPolicy } } },
      // Default: `"prom/memcached-exporter"`
      withRepository(repository): { memcachedExporter+: { image+: { repository: repository } } },
      // Default: `"v0.15.3"`
      withTag(tag): { memcachedExporter+: { image+: { tag: tag } } },
    },
    resources: {
      limits: {
        // Default: `"250Mi"`
        withMemory(memory): { memcachedExporter+: { resources+: { limits+: { memory: memory } } } },
      },
      requests: {
        // Default: `"50m"`
        withCpu(cpu): { memcachedExporter+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"50Mi"`
        withMemory(memory): { memcachedExporter+: { resources+: { requests+: { memory: memory } } } },
      },
      withLimits(limits): { memcachedExporter+: { resources+: { limits: limits } } },
      // **Note:** This function merges passed data with existing values
      withLimitsMixin(limits): { memcachedExporter+: { resources+: { limits+: limits } } },
      withRequests(requests): { memcachedExporter+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { memcachedExporter+: { resources+: { requests+: requests } } },
    },
    // The SecurityContext for memcached exporter containers
    withContainerSecurityContext(containerSecurityContext): { memcachedExporter+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for memcached exporter containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { memcachedExporter+: { containerSecurityContext+: containerSecurityContext } },
    // Whether memcached metrics should be exported
    //
    // Default: `true`
    withEnabled(enabled): { memcachedExporter+: { enabled: enabled } },
    // Extra args to add to the exporter container. Example: extraArgs: memcached.tls.enable: true memcached.tls.cert-file: /certs/cert.crt memcached.tls.key-file: /certs/cert.key memcached.tls.ca-file: /certs/ca.crt memcached.tls.insecure-skip-verify: false memcached.tls.server-name: memcached
    withExtraArgs(extraArgs): { memcachedExporter+: { extraArgs: extraArgs } },
    // Extra args to add to the exporter container. Example: extraArgs: memcached.tls.enable: true memcached.tls.cert-file: /certs/cert.crt memcached.tls.key-file: /certs/cert.key memcached.tls.ca-file: /certs/ca.crt memcached.tls.insecure-skip-verify: false memcached.tls.server-name: memcached
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { memcachedExporter+: { extraArgs+: extraArgs } },
    withImage(image): { memcachedExporter+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { memcachedExporter+: { image+: image } },
    withResources(resources): { memcachedExporter+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { memcachedExporter+: { resources+: resources } },
  },
  metaMonitoring: {
    dashboards: {
      // Annotations to add to the Grafana dashboard ConfigMap
      annotations: {
        // Default: `"/tmp/dashboards/Mimir Dashboards"`
        withK8sSidecarTargetDirectory(k8sSidecarTargetDirectory): { metaMonitoring+: { dashboards+: { annotations+: { 'k8s-sidecar-target-directory': k8sSidecarTargetDirectory } } } },
      },
      // Labels to add to the Grafana dashboard ConfigMap
      labels: {
        // Default: `"1"`
        withGrafanaDashboard(grafanaDashboard): { metaMonitoring+: { dashboards+: { labels+: { grafana_dashboard: grafanaDashboard } } } },
      },
      // Annotations to add to the Grafana dashboard ConfigMap
      withAnnotations(annotations): { metaMonitoring+: { dashboards+: { annotations: annotations } } },
      // Annotations to add to the Grafana dashboard ConfigMap
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metaMonitoring+: { dashboards+: { annotations+: annotations } } },
      // If enabled, Grafana dashboards are deployed
      //
      // Default: `false`
      withEnabled(enabled): { metaMonitoring+: { dashboards+: { enabled: enabled } } },
      // Labels to add to the Grafana dashboard ConfigMap
      withLabels(labels): { metaMonitoring+: { dashboards+: { labels: labels } } },
      // Labels to add to the Grafana dashboard ConfigMap
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metaMonitoring+: { dashboards+: { labels+: labels } } },
      // Alternative namespace to create dashboards ConfigMaps in. They are created in the Helm release namespace by default.
      withNamespace(namespace): { metaMonitoring+: { dashboards+: { namespace: namespace } } },
    },
    // DEPRECATED: Grafana Agent is deprecated and will reach the End-of-Support in the end of 2025. Users are recommended to switch to Grafana k8s-monitoring, that orchestrates the lifecycle of Grafana Alloy instances, and comes with built-in support for monitoring Grafana LGTM stacks (https://github.com/grafana/k8s-monitoring-helm/tree/k8s-monitoring-3.2.2/charts/k8s-monitoring) metaMonitoring.grafanaAgent configures the built in Grafana Agent that can scrape metrics and logs and send them to a local or remote destination
    grafanaAgent: {
      logs: {
        // Transforms each element using the function f.
        mapAdditionalClientConfigs(f): { metaMonitoring+: { grafanaAgent+: { logs+: { additionalClientConfigs: std.map(f, super.additionalClientConfigs) } } } },
        // Default destination for logs. The config here is translated to Promtail client configuration to write logs to this Loki-compatible remote. Optional.
        remote: {
          auth: {
            // The value under this key in passwordSecretName will be used as the basic authentication password. Required only if passwordSecretName is set.
            //
            // Default: `""`
            withPasswordSecretKey(passwordSecretKey): { metaMonitoring+: { grafanaAgent+: { logs+: { remote+: { auth+: { passwordSecretKey: passwordSecretKey } } } } } },
            // The value under key passwordSecretKey in this secret will be used as the basic authentication password. Required only if passwordSecretKey is set.
            //
            // Default: `""`
            withPasswordSecretName(passwordSecretName): { metaMonitoring+: { grafanaAgent+: { logs+: { remote+: { auth+: { passwordSecretName: passwordSecretName } } } } } },
            // Used to set X-Scope-OrgID header on requests. Usually not used in combination with username and password.
            //
            // Default: `""`
            withTenantId(tenantId): { metaMonitoring+: { grafanaAgent+: { logs+: { remote+: { auth+: { tenantId: tenantId } } } } } },
            // Basic authentication username. Optional.
            //
            // Default: `""`
            withUsername(username): { metaMonitoring+: { grafanaAgent+: { logs+: { remote+: { auth+: { username: username } } } } } },
          },
          withAuth(auth): { metaMonitoring+: { grafanaAgent+: { logs+: { remote+: { auth: auth } } } } },
          // **Note:** This function merges passed data with existing values
          withAuthMixin(auth): { metaMonitoring+: { grafanaAgent+: { logs+: { remote+: { auth+: auth } } } } },
          // Full URL for Loki push endpoint. Usually ends in /loki/api/v1/push
          //
          // Default: `""`
          withUrl(url): { metaMonitoring+: { grafanaAgent+: { logs+: { remote+: { url: url } } } } },
        },
        // Client configurations for the LogsInstance that will scrape Mimir pods. Follows the format of .remote.
        withAdditionalClientConfigs(additionalClientConfigs): { metaMonitoring+: { grafanaAgent+: { logs+: { additionalClientConfigs: if std.isArray(v=additionalClientConfigs) then additionalClientConfigs else [additionalClientConfigs] } } } },
        // Client configurations for the LogsInstance that will scrape Mimir pods. Follows the format of .remote.
        //
        // **Note:** This function appends passed data to existing values
        withAdditionalClientConfigsMixin(additionalClientConfigs): { metaMonitoring+: { grafanaAgent+: { logs+: { additionalClientConfigs+: if std.isArray(v=additionalClientConfigs) then additionalClientConfigs else [additionalClientConfigs] } } } },
        // To disable setting a 'cluster' label in logs, set to 'null'. To overwrite the 'cluster' label with your own value, set to a non-empty string. Keep empty string "" to have the default value in the 'cluster' label, which is the helm release name for Mimir.
        //
        // Default: `""`
        withClusterLabel(clusterLabel): { metaMonitoring+: { grafanaAgent+: { logs+: { clusterLabel: clusterLabel } } } },
        // Controls whether to create resources PodLogs and LogsInstance resources
        //
        // Default: `true`
        withEnabled(enabled): { metaMonitoring+: { grafanaAgent+: { logs+: { enabled: enabled } } } },
        // Default destination for logs. The config here is translated to Promtail client configuration to write logs to this Loki-compatible remote. Optional.
        withRemote(remote): { metaMonitoring+: { grafanaAgent+: { logs+: { remote: remote } } } },
        // Default destination for logs. The config here is translated to Promtail client configuration to write logs to this Loki-compatible remote. Optional.
        //
        // **Note:** This function merges passed data with existing values
        withRemoteMixin(remote): { metaMonitoring+: { grafanaAgent+: { logs+: { remote+: remote } } } },
      },
      // Transforms each element using the function f.
      mapTolerations(f): { metaMonitoring+: { grafanaAgent+: { tolerations: std.map(f, super.tolerations) } } },
      // Transforms each element using the function f.
      mapTopologySpreadConstraints(f): { metaMonitoring+: { grafanaAgent+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } } },
      metrics: {
        // Transforms each element using the function f.
        mapAdditionalRemoteWriteConfigs(f): { metaMonitoring+: { grafanaAgent+: { metrics+: { additionalRemoteWriteConfigs: std.map(f, super.additionalRemoteWriteConfigs) } } } },
        // Default destination for metrics. The config here is translated to remote_write configuration to push metrics to this Prometheus-compatible remote. Optional. Note that you need to configure serviceMonitor in order to have some metrics available.  If you leave the metaMonitoring.grafanaAgent.metrics.remote.url field empty, then the chart automatically fills in the address of the Mimir NGINX Service.  If metaMonitoring.grafanaAgent.metrics.remote.url is not set, then the metamonitoring metrics are sent to the Mimir cluster. You can query these metrics using the HTTP header X-Scope-OrgID: metamonitoring
        remote: {
          auth: {
            // The value under this key in passwordSecretName will be used as the basic authentication password. Required only if passwordSecretName is set.
            //
            // Default: `""`
            withPasswordSecretKey(passwordSecretKey): { metaMonitoring+: { grafanaAgent+: { metrics+: { remote+: { auth+: { passwordSecretKey: passwordSecretKey } } } } } },
            // The value under key passwordSecretKey in this secret will be used as the basic authentication password. Required only if passwordSecretKey is set.
            //
            // Default: `""`
            withPasswordSecretName(passwordSecretName): { metaMonitoring+: { grafanaAgent+: { metrics+: { remote+: { auth+: { passwordSecretName: passwordSecretName } } } } } },
            // Basic authentication username. Optional.
            //
            // Default: `""`
            withUsername(username): { metaMonitoring+: { grafanaAgent+: { metrics+: { remote+: { auth+: { username: username } } } } } },
          },
          withAuth(auth): { metaMonitoring+: { grafanaAgent+: { metrics+: { remote+: { auth: auth } } } } },
          // **Note:** This function merges passed data with existing values
          withAuthMixin(auth): { metaMonitoring+: { grafanaAgent+: { metrics+: { remote+: { auth+: auth } } } } },
          // Used to add HTTP headers to remote-write requests.
          withHeaders(headers): { metaMonitoring+: { grafanaAgent+: { metrics+: { remote+: { headers: headers } } } } },
          // Used to add HTTP headers to remote-write requests.
          //
          // **Note:** This function merges passed data with existing values
          withHeadersMixin(headers): { metaMonitoring+: { grafanaAgent+: { metrics+: { remote+: { headers+: headers } } } } },
          // Configuration for SigV4 authentication. sigv4: accessKey: abcd profile: default region: us-east-1 roleARN: arn:aws:iam::1234:role/1234 secretKey: abcd
          withSigv4(sigv4): { metaMonitoring+: { grafanaAgent+: { metrics+: { remote+: { sigv4: sigv4 } } } } },
          // Configuration for SigV4 authentication. sigv4: accessKey: abcd profile: default region: us-east-1 roleARN: arn:aws:iam::1234:role/1234 secretKey: abcd
          //
          // **Note:** This function merges passed data with existing values
          withSigv4Mixin(sigv4): { metaMonitoring+: { grafanaAgent+: { metrics+: { remote+: { sigv4+: sigv4 } } } } },
          // Full URL for Prometheus remote-write. Usually ends in /push. If you leave the url field empty, then the chart automatically fills in the address of the Mimir NGINX Service.
          //
          // Default: `""`
          withUrl(url): { metaMonitoring+: { grafanaAgent+: { metrics+: { remote+: { url: url } } } } },
        },
        scrapeK8s: {
          // Controls service discovery of kube-state-metrics.
          kubeStateMetrics: {
            labelSelectors: {
              // Default: `"kube-state-metrics"`
              withAppKubernetesIoName(appKubernetesIoName): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeK8s+: { kubeStateMetrics+: { labelSelectors+: { 'app.kubernetes.io/name': appKubernetesIoName } } } } } } },
            },
            service: {
              // Default: `"http-metrics"`
              withPort(port): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeK8s+: { kubeStateMetrics+: { service+: { port: port } } } } } } },
            },
            withLabelSelectors(labelSelectors): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeK8s+: { kubeStateMetrics+: { labelSelectors: labelSelectors } } } } } },
            // **Note:** This function merges passed data with existing values
            withLabelSelectorsMixin(labelSelectors): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeK8s+: { kubeStateMetrics+: { labelSelectors+: labelSelectors } } } } } },
            // Default: `"kube-system"`
            withNamespace(namespace): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeK8s+: { kubeStateMetrics+: { namespace: namespace } } } } } },
            withService(service): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeK8s+: { kubeStateMetrics+: { service: service } } } } } },
            // **Note:** This function merges passed data with existing values
            withServiceMixin(service): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeK8s+: { kubeStateMetrics+: { service+: service } } } } } },
          },
          // When grafanaAgent.enabled and serviceMonitor.enabled, controls whether to create ServiceMonitors CRs for cadvisor, kubelet, and kube-state-metrics. The scraped metrics are reduced to those pertaining to Mimir pods only.
          //
          // Default: `true`
          withEnabled(enabled): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeK8s+: { enabled: enabled } } } } },
          // Controls service discovery of kube-state-metrics.
          withKubeStateMetrics(kubeStateMetrics): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeK8s+: { kubeStateMetrics: kubeStateMetrics } } } } },
          // Controls service discovery of kube-state-metrics.
          //
          // **Note:** This function merges passed data with existing values
          withKubeStateMetricsMixin(kubeStateMetrics): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeK8s+: { kubeStateMetrics+: kubeStateMetrics } } } } },
        },
        // Additional remote-write for the MetricsInstance that will scrape Mimir pods. Follows the format of .remote.
        withAdditionalRemoteWriteConfigs(additionalRemoteWriteConfigs): { metaMonitoring+: { grafanaAgent+: { metrics+: { additionalRemoteWriteConfigs: if std.isArray(v=additionalRemoteWriteConfigs) then additionalRemoteWriteConfigs else [additionalRemoteWriteConfigs] } } } },
        // Additional remote-write for the MetricsInstance that will scrape Mimir pods. Follows the format of .remote.
        //
        // **Note:** This function appends passed data to existing values
        withAdditionalRemoteWriteConfigsMixin(additionalRemoteWriteConfigs): { metaMonitoring+: { grafanaAgent+: { metrics+: { additionalRemoteWriteConfigs+: if std.isArray(v=additionalRemoteWriteConfigs) then additionalRemoteWriteConfigs else [additionalRemoteWriteConfigs] } } } },
        // Controls whether to create MetricsInstance resources and ServiceMonitor resources for scraping Kubernetes (when .scrapeK8s.enabled=true).
        //
        // Default: `true`
        withEnabled(enabled): { metaMonitoring+: { grafanaAgent+: { metrics+: { enabled: enabled } } } },
        // Default destination for metrics. The config here is translated to remote_write configuration to push metrics to this Prometheus-compatible remote. Optional. Note that you need to configure serviceMonitor in order to have some metrics available.  If you leave the metaMonitoring.grafanaAgent.metrics.remote.url field empty, then the chart automatically fills in the address of the Mimir NGINX Service.  If metaMonitoring.grafanaAgent.metrics.remote.url is not set, then the metamonitoring metrics are sent to the Mimir cluster. You can query these metrics using the HTTP header X-Scope-OrgID: metamonitoring
        withRemote(remote): { metaMonitoring+: { grafanaAgent+: { metrics+: { remote: remote } } } },
        // Default destination for metrics. The config here is translated to remote_write configuration to push metrics to this Prometheus-compatible remote. Optional. Note that you need to configure serviceMonitor in order to have some metrics available.  If you leave the metaMonitoring.grafanaAgent.metrics.remote.url field empty, then the chart automatically fills in the address of the Mimir NGINX Service.  If metaMonitoring.grafanaAgent.metrics.remote.url is not set, then the metamonitoring metrics are sent to the Mimir cluster. You can query these metrics using the HTTP header X-Scope-OrgID: metamonitoring
        //
        // **Note:** This function merges passed data with existing values
        withRemoteMixin(remote): { metaMonitoring+: { grafanaAgent+: { metrics+: { remote+: remote } } } },
        // The scrape interval for all ServiceMonitors.
        //
        // Default: `"60s"`
        withScrapeInterval(scrapeInterval): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeInterval: scrapeInterval } } } },
        withScrapeK8s(scrapeK8s): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeK8s: scrapeK8s } } } },
        // **Note:** This function merges passed data with existing values
        withScrapeK8sMixin(scrapeK8s): { metaMonitoring+: { grafanaAgent+: { metrics+: { scrapeK8s+: scrapeK8s } } } },
      },
      // Helpers to construct a single item of `topologySpreadConstraints`.
      //
      // topologySpreadConstraints allows to customize the default topologySpreadConstraints. More info: https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/#topologyspreadconstraints-field
      topologySpreadConstraints: {
        // Default: `1`
        withMaxSkew(maxSkew): { maxSkew: maxSkew },
        // Default: `"kubernetes.io/hostname"`
        withTopologyKey(topologyKey): { topologyKey: topologyKey },
        // Default: `"ScheduleAnyway"`
        withWhenUnsatisfiable(whenUnsatisfiable): { whenUnsatisfiable: whenUnsatisfiable },
      },
      // Annotations to add to all monitoring.grafana.com custom resources. Does not affect the ServiceMonitors for kubernetes metrics; use serviceMonitor.annotations for that.
      withAnnotations(annotations): { metaMonitoring+: { grafanaAgent+: { annotations: annotations } } },
      // Annotations to add to all monitoring.grafana.com custom resources. Does not affect the ServiceMonitors for kubernetes metrics; use serviceMonitor.annotations for that.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metaMonitoring+: { grafanaAgent+: { annotations+: annotations } } },
      // SecurityContext of Grafana Agent containers. This is different from the SecurityContext that the operator container runs with. As of mimir-distributed 4.0.0 the agent subchart needs to have root file system write access so that the Agent pods can write temporary files where. This makes the subchart incompatible with the PodSecurityPolicy of the mimir-distributed chart.
      withContainerSecurityContext(containerSecurityContext): { metaMonitoring+: { grafanaAgent+: { containerSecurityContext: containerSecurityContext } } },
      // Controls whether to create PodLogs, MetricsInstance, LogsInstance, and GrafanaAgent CRs to scrape the ServiceMonitors of the chart and ship metrics and logs to the remote endpoints below. Note that you need to configure serviceMonitor in order to have some metrics available.
      //
      // Default: `false`
      withEnabled(enabled): { metaMonitoring+: { grafanaAgent+: { enabled: enabled } } },
      // Controls the image repository and tag for config-reloader and grafana-agent containers in the meta-monitoring StatefulSet and DaemonSet created by the grafana-agent-operator. You can define one or both sections under imageRepo. If a section is defined, you must pass repo, image and tag keys.
      withImageRepo(imageRepo): { metaMonitoring+: { grafanaAgent+: { imageRepo: imageRepo } } },
      // Controls whether to install the Grafana Agent Operator and its CRDs. Note that helm will not install CRDs if this flag is enabled during an upgrade. In that case install the CRDs manually from https://github.com/grafana/agent/tree/main/operations/agent-static-operator/crds
      //
      // Default: `false`
      withInstallOperator(installOperator): { metaMonitoring+: { grafanaAgent+: { installOperator: installOperator } } },
      // Labels to add to all monitoring.grafana.com custom resources. Does not affect the ServiceMonitors for kubernetes metrics; use serviceMonitor.labels for that.
      withLabels(labels): { metaMonitoring+: { grafanaAgent+: { labels: labels } } },
      // Labels to add to all monitoring.grafana.com custom resources. Does not affect the ServiceMonitors for kubernetes metrics; use serviceMonitor.labels for that.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metaMonitoring+: { grafanaAgent+: { labels+: labels } } },
      withLogs(logs): { metaMonitoring+: { grafanaAgent+: { logs: logs } } },
      // **Note:** This function merges passed data with existing values
      withLogsMixin(logs): { metaMonitoring+: { grafanaAgent+: { logs+: logs } } },
      withMetrics(metrics): { metaMonitoring+: { grafanaAgent+: { metrics: metrics } } },
      // **Note:** This function merges passed data with existing values
      withMetricsMixin(metrics): { metaMonitoring+: { grafanaAgent+: { metrics+: metrics } } },
      // Sets the namespace of the resources. Leave empty or unset to use the same namespace as the Helm release.
      //
      // Default: `""`
      withNamespace(namespace): { metaMonitoring+: { grafanaAgent+: { namespace: namespace } } },
      // Node selector for Deployment Pods
      withNodeSelector(nodeSelector): { metaMonitoring+: { grafanaAgent+: { nodeSelector: nodeSelector } } },
      // Node selector for Deployment Pods
      //
      // **Note:** This function merges passed data with existing values
      withNodeSelectorMixin(nodeSelector): { metaMonitoring+: { grafanaAgent+: { nodeSelector+: nodeSelector } } },
      // SecurityContext of Grafana Agent pods. This is different from the SecurityContext that the operator pod runs with. The operator pod SecurityContext is configured in the grafana-agent-operator.podSecurityContext value. As of mimir-distributed 4.0.0 the Agent DaemonSet that collects logs needs to run as root and be able to access the pod logs on each host. Because of that the agent subchart is incompatible with the PodSecurityPolicy of the mimir-distributed chart and with the Restricted policy of Pod Security Standards https://kubernetes.io/docs/concepts/security/pod-security-standards/
      withPodSecurityContext(podSecurityContext): { metaMonitoring+: { grafanaAgent+: { podSecurityContext: podSecurityContext } } },
      // Resource requests and limits for the grafana-agent and config-reloader containers in the meta-monitoring StatefulSet and DaemonSet created by the grafana-agent-operator. You can define one or both sections under resources.
      withResources(resources): { metaMonitoring+: { grafanaAgent+: { resources: resources } } },
      // Tolerations for Deployment Pods
      withTolerations(tolerations): { metaMonitoring+: { grafanaAgent+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // Tolerations for Deployment Pods
      //
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { metaMonitoring+: { grafanaAgent+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // topologySpreadConstraints allows to customize the default topologySpreadConstraints. More info: https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/#topologyspreadconstraints-field
      withTopologySpreadConstraints(topologySpreadConstraints): { metaMonitoring+: { grafanaAgent+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } } },
      // topologySpreadConstraints allows to customize the default topologySpreadConstraints. More info: https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/#topologyspreadconstraints-field
      //
      // **Note:** This function appends passed data to existing values
      withTopologySpreadConstraintsMixin(topologySpreadConstraints): { metaMonitoring+: { grafanaAgent+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } } },
    },
    prometheusRule: {
      // Transforms each element using the function f.
      mapGroups(f): { metaMonitoring+: { prometheusRule+: { groups: std.map(f, super.groups) } } },
      // PrometheusRule annotations
      withAnnotations(annotations): { metaMonitoring+: { prometheusRule+: { annotations: annotations } } },
      // PrometheusRule annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metaMonitoring+: { prometheusRule+: { annotations+: annotations } } },
      // If enabled, a PrometheusRule resource for Prometheus Operator is created
      //
      // Default: `false`
      withEnabled(enabled): { metaMonitoring+: { prometheusRule+: { enabled: enabled } } },
      // Contents of Prometheus rules file
      withGroups(groups): { metaMonitoring+: { prometheusRule+: { groups: if std.isArray(v=groups) then groups else [groups] } } },
      // Contents of Prometheus rules file
      //
      // **Note:** This function appends passed data to existing values
      withGroupsMixin(groups): { metaMonitoring+: { prometheusRule+: { groups+: if std.isArray(v=groups) then groups else [groups] } } },
      // Additional PrometheusRule labels. To find out what your Prometheus operator expects, see the Prometheus object and field spec.ruleSelector
      withLabels(labels): { metaMonitoring+: { prometheusRule+: { labels: labels } } },
      // Additional PrometheusRule labels. To find out what your Prometheus operator expects, see the Prometheus object and field spec.ruleSelector
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metaMonitoring+: { prometheusRule+: { labels+: labels } } },
      // Create standard Mimir alerts in Prometheus Operator via a PrometheusRule CRD
      //
      // Default: `false`
      withMimirAlerts(mimirAlerts): { metaMonitoring+: { prometheusRule+: { mimirAlerts: mimirAlerts } } },
      // Create standard Mimir recording rules in Prometheus Operator via a PrometheusRule CRD
      //
      // Default: `false`
      withMimirRules(mimirRules): { metaMonitoring+: { prometheusRule+: { mimirRules: mimirRules } } },
      // prometheusRule namespace. This should be the namespace where the Prometheus Operator is installed, unless the Prometheus Operator is set up to look for rules outside its namespace
      withNamespace(namespace): { metaMonitoring+: { prometheusRule+: { namespace: namespace } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { metaMonitoring+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { metaMonitoring+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // ServiceMonitor annotations
      withAnnotations(annotations): { metaMonitoring+: { serviceMonitor+: { annotations: annotations } } },
      // ServiceMonitor annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metaMonitoring+: { serviceMonitor+: { annotations+: annotations } } },
      // To disable setting a 'cluster' label in metrics, set to 'null'. To overwrite the 'cluster' label with your own value, set to a non-empty string. Keep empty string "" to have the default value in the 'cluster' label, which is the helm release name for Mimir.
      //
      // Default: `""`
      withClusterLabel(clusterLabel): { metaMonitoring+: { serviceMonitor+: { clusterLabel: clusterLabel } } },
      // If enabled, ServiceMonitor resources for Prometheus Operator are created
      //
      // Default: `false`
      withEnabled(enabled): { metaMonitoring+: { serviceMonitor+: { enabled: enabled } } },
      // ServiceMonitor scrape interval
      withInterval(interval): { metaMonitoring+: { serviceMonitor+: { interval: interval } } },
      // Additional ServiceMonitor labels
      withLabels(labels): { metaMonitoring+: { serviceMonitor+: { labels: labels } } },
      // Additional ServiceMonitor labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metaMonitoring+: { serviceMonitor+: { labels+: labels } } },
      // ServiceMonitor metric relabel configs to apply to samples before ingestion https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#monitoring.coreos.com/v1.RelabelConfig
      withMetricRelabelings(metricRelabelings): { metaMonitoring+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // ServiceMonitor metric relabel configs to apply to samples before ingestion https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#monitoring.coreos.com/v1.RelabelConfig
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { metaMonitoring+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Alternative namespace for ServiceMonitor resources If left unset, the default is to install the ServiceMonitor resources in the namespace where the chart is installed, i.e. the namespace specified for the helm command.
      withNamespace(namespace): { metaMonitoring+: { serviceMonitor+: { namespace: namespace } } },
      // Namespace selector for ServiceMonitor resources If left unset, the default is to select the namespace where the chart is installed, i.e. the namespace specified for the helm command.
      withNamespaceSelector(namespaceSelector): { metaMonitoring+: { serviceMonitor+: { namespaceSelector: namespaceSelector } } },
      // ServiceMonitor relabel configs to apply to targets before scraping https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#monitoring.coreos.com/v1.RelabelConfig
      withRelabelings(relabelings): { metaMonitoring+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // ServiceMonitor relabel configs to apply to targets before scraping https://github.com/prometheus-operator/prometheus-operator/blob/main/Documentation/api.md#monitoring.coreos.com/v1.RelabelConfig
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { metaMonitoring+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // ServiceMonitor will use http by default, but you can pick https as well
      //
      // Default: `"http"`
      withScheme(scheme): { metaMonitoring+: { serviceMonitor+: { scheme: scheme } } },
      // ServiceMonitor scrape timeout in Go duration format (e.g. 15s)
      withScrapeTimeout(scrapeTimeout): { metaMonitoring+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // ServiceMonitor will use these tlsConfig settings to make the health check requests
      withTlsConfig(tlsConfig): { metaMonitoring+: { serviceMonitor+: { tlsConfig: tlsConfig } } },
    },
    withDashboards(dashboards): { metaMonitoring+: { dashboards: dashboards } },
    // **Note:** This function merges passed data with existing values
    withDashboardsMixin(dashboards): { metaMonitoring+: { dashboards+: dashboards } },
    // DEPRECATED: Grafana Agent is deprecated and will reach the End-of-Support in the end of 2025. Users are recommended to switch to Grafana k8s-monitoring, that orchestrates the lifecycle of Grafana Alloy instances, and comes with built-in support for monitoring Grafana LGTM stacks (https://github.com/grafana/k8s-monitoring-helm/tree/k8s-monitoring-3.2.2/charts/k8s-monitoring) metaMonitoring.grafanaAgent configures the built in Grafana Agent that can scrape metrics and logs and send them to a local or remote destination
    withGrafanaAgent(grafanaAgent): { metaMonitoring+: { grafanaAgent: grafanaAgent } },
    // DEPRECATED: Grafana Agent is deprecated and will reach the End-of-Support in the end of 2025. Users are recommended to switch to Grafana k8s-monitoring, that orchestrates the lifecycle of Grafana Alloy instances, and comes with built-in support for monitoring Grafana LGTM stacks (https://github.com/grafana/k8s-monitoring-helm/tree/k8s-monitoring-3.2.2/charts/k8s-monitoring) metaMonitoring.grafanaAgent configures the built in Grafana Agent that can scrape metrics and logs and send them to a local or remote destination
    //
    // **Note:** This function merges passed data with existing values
    withGrafanaAgentMixin(grafanaAgent): { metaMonitoring+: { grafanaAgent+: grafanaAgent } },
    withPrometheusRule(prometheusRule): { metaMonitoring+: { prometheusRule: prometheusRule } },
    // **Note:** This function merges passed data with existing values
    withPrometheusRuleMixin(prometheusRule): { metaMonitoring+: { prometheusRule+: prometheusRule } },
    withServiceMonitor(serviceMonitor): { metaMonitoring+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { metaMonitoring+: { serviceMonitor+: serviceMonitor } },
  },
  metadataCache: {
    // Transforms each element using the function f.
    mapExtraContainers(f): { 'metadata-cache'+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { 'metadata-cache'+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { 'metadata-cache'+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { 'metadata-cache'+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { 'metadata-cache'+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapVolumeClaimTemplates(f): { 'metadata-cache'+: { volumeClaimTemplates: std.map(f, super.volumeClaimTemplates) } },
    // Pod Disruption Budget
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { 'metadata-cache'+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    // Service annotations and labels
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { 'metadata-cache'+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { 'metadata-cache'+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { 'metadata-cache'+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { 'metadata-cache'+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { 'metadata-cache'+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withLabels(labels): { 'metadata-cache'+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { 'metadata-cache'+: { service+: { labels+: labels } } },
    },
    // Stateful metadata-cache strategy
    statefulStrategy: {
      // Default: `"RollingUpdate"`
      withType(type): { 'metadata-cache'+: { statefulStrategy+: { type: type } } },
    },
    // Affinity for metadata-cache pods
    withAffinity(affinity): { 'metadata-cache'+: { affinity: affinity } },
    // Affinity for metadata-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { 'metadata-cache'+: { affinity+: affinity } },
    // Amount of memory allocated to metadata-cache for object storage (in MB).
    //
    // Default: `512`
    withAllocatedMemory(allocatedMemory): { 'metadata-cache'+: { allocatedMemory: allocatedMemory } },
    // Annotations for the metadata-cache pods
    withAnnotations(annotations): { 'metadata-cache'+: { annotations: annotations } },
    // Annotations for the metadata-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { 'metadata-cache'+: { annotations+: annotations } },
    // Maximum number of connections allowed
    //
    // Default: `16384`
    withConnectionLimit(connectionLimit): { 'metadata-cache'+: { connectionLimit: connectionLimit } },
    withDnsConfig(dnsConfig): { 'metadata-cache'+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { 'metadata-cache'+: { dnsConfig+: dnsConfig } },
    // Specifies whether memcached based metadata-cache should be enabled
    //
    // Default: `false`
    withEnabled(enabled): { 'metadata-cache'+: { enabled: enabled } },
    // Additional CLI args for metadata-cache
    withExtraArgs(extraArgs): { 'metadata-cache'+: { extraArgs: extraArgs } },
    // Additional CLI args for metadata-cache
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { 'metadata-cache'+: { extraArgs+: extraArgs } },
    // Additional containers to be added to the metadata-cache pod.
    withExtraContainers(extraContainers): { 'metadata-cache'+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the metadata-cache pod.
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { 'metadata-cache'+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Add extended options for metadata-cache memcached container. The format is the same as for the memcached -o/--extend flag. Example: extraExtendedOptions: 'tls,modern,track_sizes'
    //
    // Default: `""`
    withExtraExtendedOptions(extraExtendedOptions): { 'metadata-cache'+: { extraExtendedOptions: extraExtendedOptions } },
    // Additional volume mounts to be added to the metadata-cache pod (applies to both memcached and exporter containers). Example: extraVolumeMounts: - name: extra-volume mountPath: /etc/extra-volume readOnly: true
    withExtraVolumeMounts(extraVolumeMounts): { 'metadata-cache'+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volume mounts to be added to the metadata-cache pod (applies to both memcached and exporter containers). Example: extraVolumeMounts: - name: extra-volume mountPath: /etc/extra-volume readOnly: true
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { 'metadata-cache'+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volumes to be added to the metadata-cache pod (applies to both memcached and exporter containers). Example: extraVolumes: - name: extra-volume secret: secretName: extra-volume-secret
    withExtraVolumes(extraVolumes): { 'metadata-cache'+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Additional volumes to be added to the metadata-cache pod (applies to both memcached and exporter containers). Example: extraVolumes: - name: extra-volume secret: secretName: extra-volume-secret
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { 'metadata-cache'+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra init containers for metadata-cache pods
    withInitContainers(initContainers): { 'metadata-cache'+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Extra init containers for metadata-cache pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { 'metadata-cache'+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Maximum item metadata-cache for memcached (in MB).
    //
    // Default: `1`
    withMaxItemMemory(maxItemMemory): { 'metadata-cache'+: { maxItemMemory: maxItemMemory } },
    // How long each pod must be ready for before the next one is started/restarted
    //
    // Default: `60`
    withMinReadySeconds(minReadySeconds): { 'metadata-cache'+: { minReadySeconds: minReadySeconds } },
    // Node selector for metadata-cache pods
    withNodeSelector(nodeSelector): { 'metadata-cache'+: { nodeSelector: nodeSelector } },
    // Node selector for metadata-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { 'metadata-cache'+: { nodeSelector+: nodeSelector } },
    // Annotations for metadata-cache pods
    withPodAnnotations(podAnnotations): { 'metadata-cache'+: { podAnnotations: podAnnotations } },
    // Annotations for metadata-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { 'metadata-cache'+: { podAnnotations+: podAnnotations } },
    // Pod Disruption Budget
    withPodDisruptionBudget(podDisruptionBudget): { 'metadata-cache'+: { podDisruptionBudget: podDisruptionBudget } },
    // Pod Disruption Budget
    //
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { 'metadata-cache'+: { podDisruptionBudget+: podDisruptionBudget } },
    // Labels for metadata-cache pods
    withPodLabels(podLabels): { 'metadata-cache'+: { podLabels: podLabels } },
    // Labels for metadata-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { 'metadata-cache'+: { podLabels+: podLabels } },
    // Management policy for metadata-cache pods
    //
    // Default: `"Parallel"`
    withPodManagementPolicy(podManagementPolicy): { 'metadata-cache'+: { podManagementPolicy: podManagementPolicy } },
    // Port of the metadata-cache service
    //
    // Default: `11211`
    withPort(port): { 'metadata-cache'+: { port: port } },
    // The name of the PriorityClass for metadata-cache pods
    withPriorityClassName(priorityClassName): { 'metadata-cache'+: { priorityClassName: priorityClassName } },
    // Total number of metadata-cache replicas
    //
    // Default: `1`
    withReplicas(replicas): { 'metadata-cache'+: { replicas: replicas } },
    // Resource requests and limits for the metadata-cache By default a safe memory limit will be requested based on allocatedMemory value (floor (* 1.2 allocatedMemory)).
    withResources(resources): { 'metadata-cache'+: { resources: resources } },
    // Number of old ReplicaSets to retain to allow rollback (if not set, the default Kubernetes value is set to 10)
    withRevisionHistoryLimit(revisionHistoryLimit): { 'metadata-cache'+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Service annotations and labels
    withService(service): { 'metadata-cache'+: { service: service } },
    // Service annotations and labels
    //
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { 'metadata-cache'+: { service+: service } },
    // Stateful metadata-cache strategy
    withStatefulStrategy(statefulStrategy): { 'metadata-cache'+: { statefulStrategy: statefulStrategy } },
    // Stateful metadata-cache strategy
    //
    // **Note:** This function merges passed data with existing values
    withStatefulStrategyMixin(statefulStrategy): { 'metadata-cache'+: { statefulStrategy+: statefulStrategy } },
    // Grace period to allow the metadata-cache to shutdown before it is killed
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { 'metadata-cache'+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Tolerations for metadata-cache pods
    withTolerations(tolerations): { 'metadata-cache'+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for metadata-cache pods
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { 'metadata-cache'+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { 'metadata-cache'+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { 'metadata-cache'+: { topologySpreadConstraints+: topologySpreadConstraints } },
    // List of additional PVCs to be created for the metadata-cache statefulset
    withVolumeClaimTemplates(volumeClaimTemplates): { 'metadata-cache'+: { volumeClaimTemplates: if std.isArray(v=volumeClaimTemplates) then volumeClaimTemplates else [volumeClaimTemplates] } },
    // List of additional PVCs to be created for the metadata-cache statefulset
    //
    // **Note:** This function appends passed data to existing values
    withVolumeClaimTemplatesMixin(volumeClaimTemplates): { 'metadata-cache'+: { volumeClaimTemplates+: if std.isArray(v=volumeClaimTemplates) then volumeClaimTemplates else [volumeClaimTemplates] } },
  },
  mimir: {
    // Base config file for Grafana Mimir. Contains Helm templates that are evaulated at install/upgrade. To modify the resulting configuration, either copy and alter 'mimir.config' as a whole or use the 'mimir.structuredConfig' to add and modify certain YAML elements.
    //
    // Default: `"usage_stats:\n  installation_mode: helm\n\nactivity_tracker:\n  filepath: /active-query-tracker/activity.log\n\nalertma...`
    withConfig(config): { mimir+: { config: config } },
    // Additional structured values on top of the text based 'mimir.config'. Applied after the text based config is evaluated for templates. Enables adding and modifying YAML elements in the evaulated 'mimir.config'.  Additionally, consider the optional "insecure_skip_verify" key below, it allows you to skip_verify_false in case the s3_endpoint certificate is not trusted. For more information see https://grafana.com/docs/mimir/latest/references/configuration-parameters/  Example:  structuredConfig: common: storage: backend: s3 s3: bucket_name: "${BUCKET_NAME}" endpoint: "${BUCKET_HOST}:${BUCKET_PORT}" access_key_id: "${AWS_ACCESS_KEY_ID}" # This is a secret injected via an environment variable secret_access_key: "${AWS_SECRET_ACCESS_KEY}" # This is a secret injected via an environment variable http: insecure_skip_verify: true
    withStructuredConfig(structuredConfig): { mimir+: { structuredConfig: structuredConfig } },
    // Additional structured values on top of the text based 'mimir.config'. Applied after the text based config is evaluated for templates. Enables adding and modifying YAML elements in the evaulated 'mimir.config'.  Additionally, consider the optional "insecure_skip_verify" key below, it allows you to skip_verify_false in case the s3_endpoint certificate is not trusted. For more information see https://grafana.com/docs/mimir/latest/references/configuration-parameters/  Example:  structuredConfig: common: storage: backend: s3 s3: bucket_name: "${BUCKET_NAME}" endpoint: "${BUCKET_HOST}:${BUCKET_PORT}" access_key_id: "${AWS_ACCESS_KEY_ID}" # This is a secret injected via an environment variable secret_access_key: "${AWS_SECRET_ACCESS_KEY}" # This is a secret injected via an environment variable http: insecure_skip_verify: true
    //
    // **Note:** This function merges passed data with existing values
    withStructuredConfigMixin(structuredConfig): { mimir+: { structuredConfig+: structuredConfig } },
  },
  minio: {
    // Helpers to construct a single item of `buckets`.
    buckets: {
      withName(name): { name: name },
      withPolicy(policy): { policy: policy },
      withPurge(purge): { purge: purge },
    },
    image: {
      // Default: `"pgsty/silo"`
      withRepository(repository): { minio+: { image+: { repository: repository } } },
      // Default: `"RELEASE.2026-09-03T13-18-01Z"`
      withTag(tag): { minio+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapBuckets(f): { minio+: { buckets: std.map(f, super.buckets) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapBucketsByName(name, transformFunc): { minio+: { buckets: [if c.name == name then transformFunc(c) else c for c in super.buckets] } },
    mcImage: {
      // Default: `"pgsty/silo"`
      withRepository(repository): { minio+: { mcImage+: { repository: repository } } },
      // Default: `"RELEASE.2026-09-03T13-18-01Z"`
      withTag(tag): { minio+: { mcImage+: { tag: tag } } },
    },
    persistence: {
      // Default: `"5Gi"`
      withSize(size): { minio+: { persistence+: { size: size } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { minio+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"128Mi"`
        withMemory(memory): { minio+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { minio+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { minio+: { resources+: { requests+: requests } } },
    },
    withBuckets(buckets): { minio+: { buckets: if std.isArray(v=buckets) then buckets else [buckets] } },
    // **Note:** This function appends passed data to existing values
    withBucketsMixin(buckets): { minio+: { buckets+: if std.isArray(v=buckets) then buckets else [buckets] } },
    // Default: `"/tmp/minio/mc/"`
    withConfigPathmc(configPathmc): { minio+: { configPathmc: configPathmc } },
    // Default: `true`
    withEnabled(enabled): { minio+: { enabled: enabled } },
    withImage(image): { minio+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { minio+: { image+: image } },
    withMcImage(mcImage): { minio+: { mcImage: mcImage } },
    // **Note:** This function merges passed data with existing values
    withMcImageMixin(mcImage): { minio+: { mcImage+: mcImage } },
    // Default: `"standalone"`
    withMode(mode): { minio+: { mode: mode } },
    withPersistence(persistence): { minio+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { minio+: { persistence+: persistence } },
    withResources(resources): { minio+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { minio+: { resources+: resources } },
    // Default: `"supersecret"`
    withRootPassword(rootPassword): { minio+: { rootPassword: rootPassword } },
    // Default: `"grafana-mimir"`
    withRootUser(rootUser): { minio+: { rootUser: rootUser } },
  },
  overridesExporter: {
    // The SecurityContext for overrides-exporter containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { overrides_exporter+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { overrides_exporter+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { overrides_exporter+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { overrides_exporter+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { overrides_exporter+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { overrides_exporter+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { overrides_exporter+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    livenessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { overrides_exporter+: { livenessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { overrides_exporter+: { livenessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { overrides_exporter+: { livenessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { overrides_exporter+: { livenessProbe+: { httpGet+: httpGet } } },
      // Default: `45`
      withInitialDelaySeconds(initialDelaySeconds): { overrides_exporter+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { overrides_exporter+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { overrides_exporter+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { overrides_exporter+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { overrides_exporter+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { overrides_exporter+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { overrides_exporter+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { overrides_exporter+: { tolerations: std.map(f, super.tolerations) } },
    persistence: {
      withSubPath(subPath): { overrides_exporter+: { persistence+: { subPath: subPath } } },
    },
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { overrides_exporter+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { overrides_exporter+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { overrides_exporter+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { overrides_exporter+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { overrides_exporter+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `45`
      withInitialDelaySeconds(initialDelaySeconds): { overrides_exporter+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { overrides_exporter+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"128Mi"`
        withMemory(memory): { overrides_exporter+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { overrides_exporter+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { overrides_exporter+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { overrides_exporter+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { overrides_exporter+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { overrides_exporter+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { overrides_exporter+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { overrides_exporter+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { overrides_exporter+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { overrides_exporter+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { overrides_exporter+: { service+: { labels+: labels } } },
      // Default: `"ClusterIP"`
      withType(type): { overrides_exporter+: { service+: { type: type } } },
    },
    strategy: {
      rollingUpdate: {
        // Default: `"15%"`
        withMaxSurge(maxSurge): { overrides_exporter+: { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `0`
        withMaxUnavailable(maxUnavailable): { overrides_exporter+: { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { overrides_exporter+: { strategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { overrides_exporter+: { strategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { overrides_exporter+: { strategy+: { type: type } } },
    },
    withAffinity(affinity): { overrides_exporter+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { overrides_exporter+: { affinity+: affinity } },
    withAnnotations(annotations): { overrides_exporter+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { overrides_exporter+: { annotations+: annotations } },
    // The SecurityContext for overrides-exporter containers
    withContainerSecurityContext(containerSecurityContext): { overrides_exporter+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for overrides-exporter containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { overrides_exporter+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { overrides_exporter+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { overrides_exporter+: { dnsConfig+: dnsConfig } },
    // Default: `true`
    withEnabled(enabled): { overrides_exporter+: { enabled: enabled } },
    withEnv(env): { overrides_exporter+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { overrides_exporter+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { overrides_exporter+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { overrides_exporter+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { overrides_exporter+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { overrides_exporter+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { overrides_exporter+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { overrides_exporter+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { overrides_exporter+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { overrides_exporter+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { overrides_exporter+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { overrides_exporter+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Allows to override the container image of the overrides-exporter component. When set it takes precedence over what is defined in global "image".
    withImage(image): { overrides_exporter+: { image: image } },
    withInitContainers(initContainers): { overrides_exporter+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { overrides_exporter+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withLivenessProbe(livenessProbe): { overrides_exporter+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { overrides_exporter+: { livenessProbe+: livenessProbe } },
    withNodeSelector(nodeSelector): { overrides_exporter+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { overrides_exporter+: { nodeSelector+: nodeSelector } },
    withPersistence(persistence): { overrides_exporter+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { overrides_exporter+: { persistence+: persistence } },
    withPodAnnotations(podAnnotations): { overrides_exporter+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { overrides_exporter+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { overrides_exporter+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { overrides_exporter+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { overrides_exporter+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { overrides_exporter+: { podLabels+: podLabels } },
    // The name of the PriorityClass for overrides-exporter pods
    withPriorityClassName(priorityClassName): { overrides_exporter+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { overrides_exporter+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { overrides_exporter+: { readinessProbe+: readinessProbe } },
    // Default: `1`
    withReplicas(replicas): { overrides_exporter+: { replicas: replicas } },
    withResources(resources): { overrides_exporter+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { overrides_exporter+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { overrides_exporter+: { revisionHistoryLimit: revisionHistoryLimit } },
    // SecurityContext override for overrides-exporter pods
    withSecurityContext(securityContext): { overrides_exporter+: { securityContext: securityContext } },
    // SecurityContext override for overrides-exporter pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { overrides_exporter+: { securityContext+: securityContext } },
    withService(service): { overrides_exporter+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { overrides_exporter+: { service+: service } },
    withStrategy(strategy): { overrides_exporter+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { overrides_exporter+: { strategy+: strategy } },
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { overrides_exporter+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { overrides_exporter+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { overrides_exporter+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { overrides_exporter+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { overrides_exporter+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  querier: {
    // The SecurityContext for querier containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { querier+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { querier+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { querier+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { querier+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { querier+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { querier+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { querier+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    kedaAutoscaling: {
      behavior: {
        scaleDown: {
          // Transforms each element using the function f.
          mapPolicies(f): { querier+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies: std.map(f, super.policies) } } } } },
          // Helpers to construct a single item of `policies`.
          policies: {
            // Default: `120`
            withPeriodSeconds(periodSeconds): { periodSeconds: periodSeconds },
            // Default: `"Percent"`
            withType(type): { type: type },
            // Default: `10`
            withValue(value): { value: value },
          },
          withPolicies(policies): { querier+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies: if std.isArray(v=policies) then policies else [policies] } } } } },
          // **Note:** This function appends passed data to existing values
          withPoliciesMixin(policies): { querier+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies+: if std.isArray(v=policies) then policies else [policies] } } } } },
          // Default: `600`
          withStabilizationWindowSeconds(stabilizationWindowSeconds): { querier+: { kedaAutoscaling+: { behavior+: { scaleDown+: { stabilizationWindowSeconds: stabilizationWindowSeconds } } } } },
        },
        scaleUp: {
          // Transforms each element using the function f.
          mapPolicies(f): { querier+: { kedaAutoscaling+: { behavior+: { scaleUp+: { policies: std.map(f, super.policies) } } } } },
          // Helpers to construct a single item of `policies`.
          policies: {
            withPeriodSeconds(periodSeconds): { periodSeconds: periodSeconds },
            withType(type): { type: type },
            withValue(value): { value: value },
          },
          withPolicies(policies): { querier+: { kedaAutoscaling+: { behavior+: { scaleUp+: { policies: if std.isArray(v=policies) then policies else [policies] } } } } },
          // **Note:** This function appends passed data to existing values
          withPoliciesMixin(policies): { querier+: { kedaAutoscaling+: { behavior+: { scaleUp+: { policies+: if std.isArray(v=policies) then policies else [policies] } } } } },
          // Default: `60`
          withStabilizationWindowSeconds(stabilizationWindowSeconds): { querier+: { kedaAutoscaling+: { behavior+: { scaleUp+: { stabilizationWindowSeconds: stabilizationWindowSeconds } } } } },
        },
        withScaleDown(scaleDown): { querier+: { kedaAutoscaling+: { behavior+: { scaleDown: scaleDown } } } },
        // **Note:** This function merges passed data with existing values
        withScaleDownMixin(scaleDown): { querier+: { kedaAutoscaling+: { behavior+: { scaleDown+: scaleDown } } } },
        withScaleUp(scaleUp): { querier+: { kedaAutoscaling+: { behavior+: { scaleUp: scaleUp } } } },
        // **Note:** This function merges passed data with existing values
        withScaleUpMixin(scaleUp): { querier+: { kedaAutoscaling+: { behavior+: { scaleUp+: scaleUp } } } },
      },
      withBehavior(behavior): { querier+: { kedaAutoscaling+: { behavior: behavior } } },
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { querier+: { kedaAutoscaling+: { behavior+: behavior } } },
      // Default: `false`
      withEnabled(enabled): { querier+: { kedaAutoscaling+: { enabled: enabled } } },
      // Default: `10`
      withMaxReplicaCount(maxReplicaCount): { querier+: { kedaAutoscaling+: { maxReplicaCount: maxReplicaCount } } },
      // Default: `1`
      withMinReplicaCount(minReplicaCount): { querier+: { kedaAutoscaling+: { minReplicaCount: minReplicaCount } } },
      // predictiveScalingEnabled scales up the querier based on the inflight requests in the past. This helps with scaling up for predictable traffic patterns and minimizing HTTP 429 responses due to filled query queues. Due to false positive items it can increase the querier TCO.
      //
      // Default: `false`
      withPredictiveScalingEnabled(predictiveScalingEnabled): { querier+: { kedaAutoscaling+: { predictiveScalingEnabled: predictiveScalingEnabled } } },
      // The time range to consider when considering scheduler metrics for predictive scaling. For example: if lookback is 30m and period is 6d23h30m, the querier will scale based on the maximum inflight queries between 6d23h30m and 7d ago.
      //
      // Default: `"30m"`
      withPredictiveScalingLookback(predictiveScalingLookback): { querier+: { kedaAutoscaling+: { predictiveScalingLookback: predictiveScalingLookback } } },
      // The period to consider when considering scheduler metrics for predictive scaling. This is usually slightly lower than the period of the repeating query events to give scaling up lead time.
      //
      // Default: `"6d23h30m"`
      withPredictiveScalingPeriod(predictiveScalingPeriod): { querier+: { kedaAutoscaling+: { predictiveScalingPeriod: predictiveScalingPeriod } } },
      // preserveReplicas gives you the option to migrate from non-autoscaled to autoscaled deployments without losing replicas. When set to true, the replica fields in the component will be left intact. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
      //
      // Default: `false`
      withPreserveReplicas(preserveReplicas): { querier+: { kedaAutoscaling+: { preserveReplicas: preserveReplicas } } },
      // Default: `12`
      withQuerySchedulerInflightRequestsThreshold(querySchedulerInflightRequestsThreshold): { querier+: { kedaAutoscaling+: { querySchedulerInflightRequestsThreshold: querySchedulerInflightRequestsThreshold } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { querier+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { querier+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { querier+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { querier+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { querier+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { querier+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { querier+: { tolerations: std.map(f, super.tolerations) } },
    persistence: {
      withSubPath(subPath): { querier+: { persistence+: { subPath: subPath } } },
    },
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { querier+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { querier+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { querier+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { querier+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { querier+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `45`
      withInitialDelaySeconds(initialDelaySeconds): { querier+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { querier+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"128Mi"`
        withMemory(memory): { querier+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { querier+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { querier+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { querier+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { querier+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { querier+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { querier+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { querier+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { querier+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { querier+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { querier+: { service+: { labels+: labels } } },
      // https://kubernetes.io/docs/concepts/services-networking/service/#traffic-distribution
      //
      // Default: `""`
      withTrafficDistribution(trafficDistribution): { querier+: { service+: { trafficDistribution: trafficDistribution } } },
      // Default: `"ClusterIP"`
      withType(type): { querier+: { service+: { type: type } } },
    },
    strategy: {
      rollingUpdate: {
        // Default: `"15%"`
        withMaxSurge(maxSurge): { querier+: { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `0`
        withMaxUnavailable(maxUnavailable): { querier+: { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { querier+: { strategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { querier+: { strategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { querier+: { strategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { querier+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { querier+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { querier+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    withAffinity(affinity): { querier+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { querier+: { affinity+: affinity } },
    withAnnotations(annotations): { querier+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { querier+: { annotations+: annotations } },
    // The SecurityContext for querier containers
    withContainerSecurityContext(containerSecurityContext): { querier+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for querier containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { querier+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { querier+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { querier+: { dnsConfig+: dnsConfig } },
    // Whether to render the manifests related to the querier component.
    //
    // Default: `true`
    withEnabled(enabled): { querier+: { enabled: enabled } },
    withEnv(env): { querier+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { querier+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { querier+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { querier+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { querier+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { querier+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { querier+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { querier+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { querier+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { querier+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { querier+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { querier+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Allows to override the container image of the querier component. When set it takes precedence over what is defined in global "image".
    withImage(image): { querier+: { image: image } },
    withInitContainers(initContainers): { querier+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { querier+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    withKedaAutoscaling(kedaAutoscaling): { querier+: { kedaAutoscaling: kedaAutoscaling } },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    //
    // **Note:** This function merges passed data with existing values
    withKedaAutoscalingMixin(kedaAutoscaling): { querier+: { kedaAutoscaling+: kedaAutoscaling } },
    withNodeSelector(nodeSelector): { querier+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { querier+: { nodeSelector+: nodeSelector } },
    withPersistence(persistence): { querier+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { querier+: { persistence+: persistence } },
    withPodAnnotations(podAnnotations): { querier+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { querier+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { querier+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { querier+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { querier+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { querier+: { podLabels+: podLabels } },
    // The name of the PriorityClass for querier pods
    withPriorityClassName(priorityClassName): { querier+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { querier+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { querier+: { readinessProbe+: readinessProbe } },
    // Default: `2`
    withReplicas(replicas): { querier+: { replicas: replicas } },
    withResources(resources): { querier+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { querier+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { querier+: { revisionHistoryLimit: revisionHistoryLimit } },
    // SecurityContext override for querier pods
    withSecurityContext(securityContext): { querier+: { securityContext: securityContext } },
    // SecurityContext override for querier pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { querier+: { securityContext+: securityContext } },
    withService(service): { querier+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { querier+: { service+: service } },
    withStrategy(strategy): { querier+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { querier+: { strategy+: strategy } },
    // Default: `180`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { querier+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { querier+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { querier+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { querier+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { querier+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  queryFrontend: {
    // The SecurityContext for query-frontend containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { query_frontend+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { query_frontend+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { query_frontend+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { query_frontend+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { query_frontend+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { query_frontend+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { query_frontend+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    kedaAutoscaling: {
      behavior: {
        scaleDown: {
          // Transforms each element using the function f.
          mapPolicies(f): { query_frontend+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies: std.map(f, super.policies) } } } } },
          // Helpers to construct a single item of `policies`.
          policies: {
            // Default: `60`
            withPeriodSeconds(periodSeconds): { periodSeconds: periodSeconds },
            // Default: `"Percent"`
            withType(type): { type: type },
            // Default: `10`
            withValue(value): { value: value },
          },
          withPolicies(policies): { query_frontend+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies: if std.isArray(v=policies) then policies else [policies] } } } } },
          // **Note:** This function appends passed data to existing values
          withPoliciesMixin(policies): { query_frontend+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies+: if std.isArray(v=policies) then policies else [policies] } } } } },
        },
        withScaleDown(scaleDown): { query_frontend+: { kedaAutoscaling+: { behavior+: { scaleDown: scaleDown } } } },
        // **Note:** This function merges passed data with existing values
        withScaleDownMixin(scaleDown): { query_frontend+: { kedaAutoscaling+: { behavior+: { scaleDown+: scaleDown } } } },
      },
      withBehavior(behavior): { query_frontend+: { kedaAutoscaling+: { behavior: behavior } } },
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { query_frontend+: { kedaAutoscaling+: { behavior+: behavior } } },
      // Default: `false`
      withEnabled(enabled): { query_frontend+: { kedaAutoscaling+: { enabled: enabled } } },
      // Default: `10`
      withMaxReplicaCount(maxReplicaCount): { query_frontend+: { kedaAutoscaling+: { maxReplicaCount: maxReplicaCount } } },
      // Default: `1`
      withMinReplicaCount(minReplicaCount): { query_frontend+: { kedaAutoscaling+: { minReplicaCount: minReplicaCount } } },
      // preserveReplicas gives you the option to migrate from non-autoscaled to autoscaled deployments without losing replicas. When set to true, the replica fields in the component will be left intact. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
      //
      // Default: `false`
      withPreserveReplicas(preserveReplicas): { query_frontend+: { kedaAutoscaling+: { preserveReplicas: preserveReplicas } } },
      // Target CPU utilization percentage for KEDA autoscaling. This controls the headroom each pod has compared to its current usage. targetting lower percentages overprovisions the containers, so they can handle bursts of traffic and tolerate failures without waiting to scale out.
      //
      // Default: `75`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { query_frontend+: { kedaAutoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // Target memory utilization percentage for KEDA autoscaling. This controls the headroom each pod has compared to its current usage. targetting lower percentages overprovisions the containers, so they can handle bursts of traffic and tolerate failures without waiting to scale out.
      //
      // Default: `100`
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { query_frontend+: { kedaAutoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { query_frontend+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { query_frontend+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { query_frontend+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { query_frontend+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { query_frontend+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { query_frontend+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { query_frontend+: { tolerations: std.map(f, super.tolerations) } },
    persistence: {
      withSubPath(subPath): { query_frontend+: { persistence+: { subPath: subPath } } },
    },
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { query_frontend+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { query_frontend+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { query_frontend+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { query_frontend+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { query_frontend+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `45`
      withInitialDelaySeconds(initialDelaySeconds): { query_frontend+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { query_frontend+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"128Mi"`
        withMemory(memory): { query_frontend+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { query_frontend+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { query_frontend+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { query_frontend+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { query_frontend+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { query_frontend+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { query_frontend+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { query_frontend+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { query_frontend+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { query_frontend+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { query_frontend+: { service+: { labels+: labels } } },
      // https://kubernetes.io/docs/concepts/services-networking/service/#traffic-distribution
      //
      // Default: `""`
      withTrafficDistribution(trafficDistribution): { query_frontend+: { service+: { trafficDistribution: trafficDistribution } } },
      // Default: `"ClusterIP"`
      withType(type): { query_frontend+: { service+: { type: type } } },
    },
    strategy: {
      rollingUpdate: {
        // Default: `"15%"`
        withMaxSurge(maxSurge): { query_frontend+: { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `0`
        withMaxUnavailable(maxUnavailable): { query_frontend+: { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { query_frontend+: { strategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { query_frontend+: { strategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { query_frontend+: { strategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { query_frontend+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { query_frontend+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { query_frontend+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    withAffinity(affinity): { query_frontend+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { query_frontend+: { affinity+: affinity } },
    withAnnotations(annotations): { query_frontend+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { query_frontend+: { annotations+: annotations } },
    // The SecurityContext for query-frontend containers
    withContainerSecurityContext(containerSecurityContext): { query_frontend+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for query-frontend containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { query_frontend+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { query_frontend+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { query_frontend+: { dnsConfig+: dnsConfig } },
    // Whether to render the manifests related to the query-frontend component.
    //
    // Default: `true`
    withEnabled(enabled): { query_frontend+: { enabled: enabled } },
    withEnv(env): { query_frontend+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { query_frontend+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { query_frontend+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { query_frontend+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { query_frontend+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { query_frontend+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { query_frontend+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { query_frontend+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { query_frontend+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { query_frontend+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { query_frontend+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { query_frontend+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Allows to override the container image of the query-frontend component. When set it takes precedence over what is defined in global "image".
    withImage(image): { query_frontend+: { image: image } },
    withInitContainers(initContainers): { query_frontend+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { query_frontend+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    withKedaAutoscaling(kedaAutoscaling): { query_frontend+: { kedaAutoscaling: kedaAutoscaling } },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    //
    // **Note:** This function merges passed data with existing values
    withKedaAutoscalingMixin(kedaAutoscaling): { query_frontend+: { kedaAutoscaling+: kedaAutoscaling } },
    withNodeSelector(nodeSelector): { query_frontend+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { query_frontend+: { nodeSelector+: nodeSelector } },
    withPersistence(persistence): { query_frontend+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { query_frontend+: { persistence+: persistence } },
    withPodAnnotations(podAnnotations): { query_frontend+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { query_frontend+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { query_frontend+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { query_frontend+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { query_frontend+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { query_frontend+: { podLabels+: podLabels } },
    // The name of the PriorityClass for query-frontend pods
    withPriorityClassName(priorityClassName): { query_frontend+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { query_frontend+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { query_frontend+: { readinessProbe+: readinessProbe } },
    // Default: `1`
    withReplicas(replicas): { query_frontend+: { replicas: replicas } },
    withResources(resources): { query_frontend+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { query_frontend+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { query_frontend+: { revisionHistoryLimit: revisionHistoryLimit } },
    // SecurityContext override for query-fronted pods
    withSecurityContext(securityContext): { query_frontend+: { securityContext: securityContext } },
    // SecurityContext override for query-fronted pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { query_frontend+: { securityContext+: securityContext } },
    withService(service): { query_frontend+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { query_frontend+: { service+: service } },
    withStrategy(strategy): { query_frontend+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { query_frontend+: { strategy+: strategy } },
    // Default: `390`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { query_frontend+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { query_frontend+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { query_frontend+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { query_frontend+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { query_frontend+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  queryScheduler: {
    // The SecurityContext for query-scheduler containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { query_scheduler+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { query_scheduler+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { query_scheduler+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { query_scheduler+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { query_scheduler+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { query_scheduler+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { query_scheduler+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { query_scheduler+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { query_scheduler+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { query_scheduler+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { query_scheduler+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { query_scheduler+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { query_scheduler+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { query_scheduler+: { tolerations: std.map(f, super.tolerations) } },
    persistence: {
      withSubPath(subPath): { query_scheduler+: { persistence+: { subPath: subPath } } },
    },
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { query_scheduler+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { query_scheduler+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { query_scheduler+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { query_scheduler+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { query_scheduler+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `45`
      withInitialDelaySeconds(initialDelaySeconds): { query_scheduler+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { query_scheduler+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"128Mi"`
        withMemory(memory): { query_scheduler+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { query_scheduler+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { query_scheduler+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { query_scheduler+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { query_scheduler+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { query_scheduler+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { query_scheduler+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { query_scheduler+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { query_scheduler+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { query_scheduler+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { query_scheduler+: { service+: { labels+: labels } } },
      // https://kubernetes.io/docs/concepts/services-networking/service/#traffic-distribution
      //
      // Default: `""`
      withTrafficDistribution(trafficDistribution): { query_scheduler+: { service+: { trafficDistribution: trafficDistribution } } },
      // Default: `"ClusterIP"`
      withType(type): { query_scheduler+: { service+: { type: type } } },
    },
    strategy: {
      rollingUpdate: {
        // Default: `1`
        withMaxSurge(maxSurge): { query_scheduler+: { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `0`
        withMaxUnavailable(maxUnavailable): { query_scheduler+: { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { query_scheduler+: { strategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { query_scheduler+: { strategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { query_scheduler+: { strategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { query_scheduler+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { query_scheduler+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { query_scheduler+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    withAffinity(affinity): { query_scheduler+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { query_scheduler+: { affinity+: affinity } },
    withAnnotations(annotations): { query_scheduler+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { query_scheduler+: { annotations+: annotations } },
    // The SecurityContext for query-scheduler containers
    withContainerSecurityContext(containerSecurityContext): { query_scheduler+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for query-scheduler containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { query_scheduler+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { query_scheduler+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { query_scheduler+: { dnsConfig+: dnsConfig } },
    // Default: `true`
    withEnabled(enabled): { query_scheduler+: { enabled: enabled } },
    withEnv(env): { query_scheduler+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { query_scheduler+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { query_scheduler+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { query_scheduler+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { query_scheduler+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { query_scheduler+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { query_scheduler+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { query_scheduler+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { query_scheduler+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { query_scheduler+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { query_scheduler+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { query_scheduler+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Allows to override the container image of the query-scheduler component. When set it takes precedence over what is defined in global "image".
    withImage(image): { query_scheduler+: { image: image } },
    withInitContainers(initContainers): { query_scheduler+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { query_scheduler+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withNodeSelector(nodeSelector): { query_scheduler+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { query_scheduler+: { nodeSelector+: nodeSelector } },
    withPersistence(persistence): { query_scheduler+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { query_scheduler+: { persistence+: persistence } },
    withPodAnnotations(podAnnotations): { query_scheduler+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { query_scheduler+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { query_scheduler+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { query_scheduler+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { query_scheduler+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { query_scheduler+: { podLabels+: podLabels } },
    // The name of the PriorityClass for query-scheduler pods
    withPriorityClassName(priorityClassName): { query_scheduler+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { query_scheduler+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { query_scheduler+: { readinessProbe+: readinessProbe } },
    // Default: `2`
    withReplicas(replicas): { query_scheduler+: { replicas: replicas } },
    withResources(resources): { query_scheduler+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { query_scheduler+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { query_scheduler+: { revisionHistoryLimit: revisionHistoryLimit } },
    // SecurityContext override for query-scheduler pods
    withSecurityContext(securityContext): { query_scheduler+: { securityContext: securityContext } },
    // SecurityContext override for query-scheduler pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { query_scheduler+: { securityContext+: securityContext } },
    withService(service): { query_scheduler+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { query_scheduler+: { service+: service } },
    withStrategy(strategy): { query_scheduler+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { query_scheduler+: { strategy+: strategy } },
    // Default: `180`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { query_scheduler+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { query_scheduler+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { query_scheduler+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { query_scheduler+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { query_scheduler+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  rbac: {
    // podSecurityContext is the default pod security context for Mimir, gateway, and cache components. When installing on OpenShift, override podSecurityContext settings with  rbac: podSecurityContext: fsGroup: null runAsGroup: null runAsUser: null
    podSecurityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { rbac+: { podSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `10001`
      withFsGroup(fsGroup): { rbac+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Default: `10001`
      withRunAsGroup(runAsGroup): { rbac+: { podSecurityContext+: { runAsGroup: runAsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { rbac+: { podSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `10001`
      withRunAsUser(runAsUser): { rbac+: { podSecurityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { rbac+: { podSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { rbac+: { podSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    // PSP configuration
    podSecurityPolicy: {
      fsGroup: {
        // Transforms each element using the function f.
        mapRanges(f): { rbac+: { podSecurityPolicy+: { fsGroup+: { ranges: std.map(f, super.ranges) } } } },
        // Helpers to construct a single item of `ranges`.
        ranges: {
          // Default: `65535`
          withMax(max): { max: max },
          // Default: `1`
          withMin(min): { min: min },
        },
        withRanges(ranges): { rbac+: { podSecurityPolicy+: { fsGroup+: { ranges: if std.isArray(v=ranges) then ranges else [ranges] } } } },
        // **Note:** This function appends passed data to existing values
        withRangesMixin(ranges): { rbac+: { podSecurityPolicy+: { fsGroup+: { ranges+: if std.isArray(v=ranges) then ranges else [ranges] } } } },
        // Default: `"MustRunAs"`
        withRule(rule): { rbac+: { podSecurityPolicy+: { fsGroup+: { rule: rule } } } },
      },
      // Transforms each element using the function f.
      mapAdditionalVolumes(f): { rbac+: { podSecurityPolicy+: { additionalVolumes: std.map(f, super.additionalVolumes) } } },
      runAsUser: {
        // Default: `"MustRunAsNonRoot"`
        withRule(rule): { rbac+: { podSecurityPolicy+: { runAsUser+: { rule: rule } } } },
      },
      seLinux: {
        // Default: `"RunAsAny"`
        withRule(rule): { rbac+: { podSecurityPolicy+: { seLinux+: { rule: rule } } } },
      },
      supplementalGroups: {
        // Transforms each element using the function f.
        mapRanges(f): { rbac+: { podSecurityPolicy+: { supplementalGroups+: { ranges: std.map(f, super.ranges) } } } },
        // Helpers to construct a single item of `ranges`.
        ranges: {
          // Default: `65535`
          withMax(max): { max: max },
          // Default: `1`
          withMin(min): { min: min },
        },
        withRanges(ranges): { rbac+: { podSecurityPolicy+: { supplementalGroups+: { ranges: if std.isArray(v=ranges) then ranges else [ranges] } } } },
        // **Note:** This function appends passed data to existing values
        withRangesMixin(ranges): { rbac+: { podSecurityPolicy+: { supplementalGroups+: { ranges+: if std.isArray(v=ranges) then ranges else [ranges] } } } },
        // Default: `"MustRunAs"`
        withRule(rule): { rbac+: { podSecurityPolicy+: { supplementalGroups+: { rule: rule } } } },
      },
      withAdditionalVolumes(additionalVolumes): { rbac+: { podSecurityPolicy+: { additionalVolumes: if std.isArray(v=additionalVolumes) then additionalVolumes else [additionalVolumes] } } },
      // **Note:** This function appends passed data to existing values
      withAdditionalVolumesMixin(additionalVolumes): { rbac+: { podSecurityPolicy+: { additionalVolumes+: if std.isArray(v=additionalVolumes) then additionalVolumes else [additionalVolumes] } } },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { rbac+: { podSecurityPolicy+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withFsGroup(fsGroup): { rbac+: { podSecurityPolicy+: { fsGroup: fsGroup } } },
      // **Note:** This function merges passed data with existing values
      withFsGroupMixin(fsGroup): { rbac+: { podSecurityPolicy+: { fsGroup+: fsGroup } } },
      // Default: `false`
      withHostIPC(hostIPC): { rbac+: { podSecurityPolicy+: { hostIPC: hostIPC } } },
      // Default: `false`
      withHostNetwork(hostNetwork): { rbac+: { podSecurityPolicy+: { hostNetwork: hostNetwork } } },
      // Default: `false`
      withHostPID(hostPID): { rbac+: { podSecurityPolicy+: { hostPID: hostPID } } },
      // Default: `false`
      withPrivileged(privileged): { rbac+: { podSecurityPolicy+: { privileged: privileged } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { rbac+: { podSecurityPolicy+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      withRunAsUser(runAsUser): { rbac+: { podSecurityPolicy+: { runAsUser: runAsUser } } },
      // **Note:** This function merges passed data with existing values
      withRunAsUserMixin(runAsUser): { rbac+: { podSecurityPolicy+: { runAsUser+: runAsUser } } },
      withSeLinux(seLinux): { rbac+: { podSecurityPolicy+: { seLinux: seLinux } } },
      // **Note:** This function merges passed data with existing values
      withSeLinuxMixin(seLinux): { rbac+: { podSecurityPolicy+: { seLinux+: seLinux } } },
      // Default: `"runtime/default"`
      withSeccompProfile(seccompProfile): { rbac+: { podSecurityPolicy+: { seccompProfile: seccompProfile } } },
      withSupplementalGroups(supplementalGroups): { rbac+: { podSecurityPolicy+: { supplementalGroups: supplementalGroups } } },
      // **Note:** This function merges passed data with existing values
      withSupplementalGroupsMixin(supplementalGroups): { rbac+: { podSecurityPolicy+: { supplementalGroups+: supplementalGroups } } },
    },
    // If true, PodSecurityPolicy will be rendered by the chart on Kubernetes 1.24. By default the PodSecurityPolicy is not rendered on version 1.24.
    //
    // Default: `true`
    withCreate(create): { rbac+: { create: create } },
    // Default: `false`
    withForcePSPOnKubernetes124(forcePSPOnKubernetes124): { rbac+: { forcePSPOnKubernetes124: forcePSPOnKubernetes124 } },
    // podSecurityContext is the default pod security context for Mimir, gateway, and cache components. When installing on OpenShift, override podSecurityContext settings with  rbac: podSecurityContext: fsGroup: null runAsGroup: null runAsUser: null
    withPodSecurityContext(podSecurityContext): { rbac+: { podSecurityContext: podSecurityContext } },
    // podSecurityContext is the default pod security context for Mimir, gateway, and cache components. When installing on OpenShift, override podSecurityContext settings with  rbac: podSecurityContext: fsGroup: null runAsGroup: null runAsUser: null
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { rbac+: { podSecurityContext+: podSecurityContext } },
    // PSP configuration
    withPodSecurityPolicy(podSecurityPolicy): { rbac+: { podSecurityPolicy: podSecurityPolicy } },
    // PSP configuration
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityPolicyMixin(podSecurityPolicy): { rbac+: { podSecurityPolicy+: podSecurityPolicy } },
    // For GKE/EKS/AKS use 'type: psp'. For OpenShift use 'type: scc'
    //
    // Default: `"psp"`
    withType(type): { rbac+: { type: type } },
  },
  resultsCache: {
    // Transforms each element using the function f.
    mapExtraContainers(f): { 'results-cache'+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { 'results-cache'+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { 'results-cache'+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { 'results-cache'+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { 'results-cache'+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapVolumeClaimTemplates(f): { 'results-cache'+: { volumeClaimTemplates: std.map(f, super.volumeClaimTemplates) } },
    // Pod Disruption Budget
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { 'results-cache'+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    // Service annotations and labels
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { 'results-cache'+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { 'results-cache'+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { 'results-cache'+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { 'results-cache'+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { 'results-cache'+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      withLabels(labels): { 'results-cache'+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { 'results-cache'+: { service+: { labels+: labels } } },
    },
    // Stateful results-cache strategy
    statefulStrategy: {
      // Default: `"RollingUpdate"`
      withType(type): { 'results-cache'+: { statefulStrategy+: { type: type } } },
    },
    // Affinity for results-cache pods
    withAffinity(affinity): { 'results-cache'+: { affinity: affinity } },
    // Affinity for results-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { 'results-cache'+: { affinity+: affinity } },
    // Amount of memory allocated to results-cache for object storage (in MB).
    //
    // Default: `512`
    withAllocatedMemory(allocatedMemory): { 'results-cache'+: { allocatedMemory: allocatedMemory } },
    // Annotations for the results-cache pods
    withAnnotations(annotations): { 'results-cache'+: { annotations: annotations } },
    // Annotations for the results-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { 'results-cache'+: { annotations+: annotations } },
    // Maximum number of connections allowed
    //
    // Default: `16384`
    withConnectionLimit(connectionLimit): { 'results-cache'+: { connectionLimit: connectionLimit } },
    withDnsConfig(dnsConfig): { 'results-cache'+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { 'results-cache'+: { dnsConfig+: dnsConfig } },
    // Specifies whether memcached based results-cache should be enabled
    //
    // Default: `false`
    withEnabled(enabled): { 'results-cache'+: { enabled: enabled } },
    // Additional CLI args for results-cache
    withExtraArgs(extraArgs): { 'results-cache'+: { extraArgs: extraArgs } },
    // Additional CLI args for results-cache
    //
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { 'results-cache'+: { extraArgs+: extraArgs } },
    // Additional containers to be added to the results-cache pod.
    withExtraContainers(extraContainers): { 'results-cache'+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the results-cache pod.
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { 'results-cache'+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Add extended options for results-cache memcached container. The format is the same as for the memcached -o/--extend flag. Example: extraExtendedOptions: 'tls,modern,track_sizes'
    //
    // Default: `""`
    withExtraExtendedOptions(extraExtendedOptions): { 'results-cache'+: { extraExtendedOptions: extraExtendedOptions } },
    // Additional volume mounts to be added to the results-cache pod (applies to both memcached and exporter containers). Example: extraVolumeMounts: - name: extra-volume mountPath: /etc/extra-volume readOnly: true
    withExtraVolumeMounts(extraVolumeMounts): { 'results-cache'+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volume mounts to be added to the results-cache pod (applies to both memcached and exporter containers). Example: extraVolumeMounts: - name: extra-volume mountPath: /etc/extra-volume readOnly: true
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { 'results-cache'+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Additional volumes to be added to the results-cache pod (applies to both memcached and exporter containers). Example: extraVolumes: - name: extra-volume secret: secretName: extra-volume-secret
    withExtraVolumes(extraVolumes): { 'results-cache'+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Additional volumes to be added to the results-cache pod (applies to both memcached and exporter containers). Example: extraVolumes: - name: extra-volume secret: secretName: extra-volume-secret
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { 'results-cache'+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra init containers for results-cache pods
    withInitContainers(initContainers): { 'results-cache'+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Extra init containers for results-cache pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { 'results-cache'+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Maximum item results-cache for memcached (in MB).
    //
    // Default: `25`
    withMaxItemMemory(maxItemMemory): { 'results-cache'+: { maxItemMemory: maxItemMemory } },
    // How long each pod must be ready for before the next one is started/restarted
    //
    // Default: `60`
    withMinReadySeconds(minReadySeconds): { 'results-cache'+: { minReadySeconds: minReadySeconds } },
    // Node selector for results-cache pods
    withNodeSelector(nodeSelector): { 'results-cache'+: { nodeSelector: nodeSelector } },
    // Node selector for results-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { 'results-cache'+: { nodeSelector+: nodeSelector } },
    // Annotations for results-cache pods
    withPodAnnotations(podAnnotations): { 'results-cache'+: { podAnnotations: podAnnotations } },
    // Annotations for results-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { 'results-cache'+: { podAnnotations+: podAnnotations } },
    // Pod Disruption Budget
    withPodDisruptionBudget(podDisruptionBudget): { 'results-cache'+: { podDisruptionBudget: podDisruptionBudget } },
    // Pod Disruption Budget
    //
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { 'results-cache'+: { podDisruptionBudget+: podDisruptionBudget } },
    // Labels for results-cache pods
    withPodLabels(podLabels): { 'results-cache'+: { podLabels: podLabels } },
    // Labels for results-cache pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { 'results-cache'+: { podLabels+: podLabels } },
    // Management policy for results-cache pods
    //
    // Default: `"Parallel"`
    withPodManagementPolicy(podManagementPolicy): { 'results-cache'+: { podManagementPolicy: podManagementPolicy } },
    // Port of the results-cache service
    //
    // Default: `11211`
    withPort(port): { 'results-cache'+: { port: port } },
    // The name of the PriorityClass for results-cache pods
    withPriorityClassName(priorityClassName): { 'results-cache'+: { priorityClassName: priorityClassName } },
    // Total number of results-cache replicas
    //
    // Default: `1`
    withReplicas(replicas): { 'results-cache'+: { replicas: replicas } },
    // Resource requests and limits for the results-cache By default a safe memory limit will be requested based on allocatedMemory value (floor (* 1.2 allocatedMemory)).
    withResources(resources): { 'results-cache'+: { resources: resources } },
    // Number of old ReplicaSets to retain to allow rollback (if not set, the default Kubernetes value is set to 10)
    withRevisionHistoryLimit(revisionHistoryLimit): { 'results-cache'+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Service annotations and labels
    withService(service): { 'results-cache'+: { service: service } },
    // Service annotations and labels
    //
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { 'results-cache'+: { service+: service } },
    // Stateful results-cache strategy
    withStatefulStrategy(statefulStrategy): { 'results-cache'+: { statefulStrategy: statefulStrategy } },
    // Stateful results-cache strategy
    //
    // **Note:** This function merges passed data with existing values
    withStatefulStrategyMixin(statefulStrategy): { 'results-cache'+: { statefulStrategy+: statefulStrategy } },
    // Grace period to allow the results-cache to shutdown before it is killed
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { 'results-cache'+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // Tolerations for results-cache pods
    withTolerations(tolerations): { 'results-cache'+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations for results-cache pods
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { 'results-cache'+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { 'results-cache'+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { 'results-cache'+: { topologySpreadConstraints+: topologySpreadConstraints } },
    // List of additional PVCs to be created for the results-cache statefulset
    withVolumeClaimTemplates(volumeClaimTemplates): { 'results-cache'+: { volumeClaimTemplates: if std.isArray(v=volumeClaimTemplates) then volumeClaimTemplates else [volumeClaimTemplates] } },
    // List of additional PVCs to be created for the results-cache statefulset
    //
    // **Note:** This function appends passed data to existing values
    withVolumeClaimTemplatesMixin(volumeClaimTemplates): { 'results-cache'+: { volumeClaimTemplates+: if std.isArray(v=volumeClaimTemplates) then volumeClaimTemplates else [volumeClaimTemplates] } },
  },
  // Setting for the Grafana Rollout Operator https://github.com/grafana/helm-charts/tree/main/charts/rollout-operator
  rolloutOperator: {
    // podSecurityContext is the pod security context for the rollout operator. When installing on OpenShift, override podSecurityContext settings with  rollout_operator: podSecurityContext: fsGroup: null runAsGroup: null runAsUser: null
    podSecurityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { rollout_operator+: { podSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `10001`
      withFsGroup(fsGroup): { rollout_operator+: { podSecurityContext+: { fsGroup: fsGroup } } },
      // Default: `10001`
      withRunAsGroup(runAsGroup): { rollout_operator+: { podSecurityContext+: { runAsGroup: runAsGroup } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { rollout_operator+: { podSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `10001`
      withRunAsUser(runAsUser): { rollout_operator+: { podSecurityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { rollout_operator+: { podSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { rollout_operator+: { podSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { rollout_operator+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { rollout_operator+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { rollout_operator+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { rollout_operator+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { rollout_operator+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { rollout_operator+: { securityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { rollout_operator+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // Default: `true`
    withEnabled(enabled): { rollout_operator+: { enabled: enabled } },
    // podSecurityContext is the pod security context for the rollout operator. When installing on OpenShift, override podSecurityContext settings with  rollout_operator: podSecurityContext: fsGroup: null runAsGroup: null runAsUser: null
    withPodSecurityContext(podSecurityContext): { rollout_operator+: { podSecurityContext: podSecurityContext } },
    // podSecurityContext is the pod security context for the rollout operator. When installing on OpenShift, override podSecurityContext settings with  rollout_operator: podSecurityContext: fsGroup: null runAsGroup: null runAsUser: null
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { rollout_operator+: { podSecurityContext+: podSecurityContext } },
    withSecurityContext(securityContext): { rollout_operator+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { rollout_operator+: { securityContext+: securityContext } },
  },
  ruler: {
    // The SecurityContext for ruler containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { ruler+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { ruler+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { ruler+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { ruler+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { ruler+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { ruler+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { ruler+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    kedaAutoscaling: {
      behavior: {
        scaleDown: {
          // Transforms each element using the function f.
          mapPolicies(f): { ruler+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies: std.map(f, super.policies) } } } } },
          // Helpers to construct a single item of `policies`.
          policies: {
            // Default: `600`
            withPeriodSeconds(periodSeconds): { periodSeconds: periodSeconds },
            // Default: `"Percent"`
            withType(type): { type: type },
            // Default: `10`
            withValue(value): { value: value },
          },
          withPolicies(policies): { ruler+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies: if std.isArray(v=policies) then policies else [policies] } } } } },
          // **Note:** This function appends passed data to existing values
          withPoliciesMixin(policies): { ruler+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies+: if std.isArray(v=policies) then policies else [policies] } } } } },
        },
        withScaleDown(scaleDown): { ruler+: { kedaAutoscaling+: { behavior+: { scaleDown: scaleDown } } } },
        // **Note:** This function merges passed data with existing values
        withScaleDownMixin(scaleDown): { ruler+: { kedaAutoscaling+: { behavior+: { scaleDown+: scaleDown } } } },
      },
      withBehavior(behavior): { ruler+: { kedaAutoscaling+: { behavior: behavior } } },
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { ruler+: { kedaAutoscaling+: { behavior+: behavior } } },
      // Default: `false`
      withEnabled(enabled): { ruler+: { kedaAutoscaling+: { enabled: enabled } } },
      // Default: `10`
      withMaxReplicaCount(maxReplicaCount): { ruler+: { kedaAutoscaling+: { maxReplicaCount: maxReplicaCount } } },
      // Default: `1`
      withMinReplicaCount(minReplicaCount): { ruler+: { kedaAutoscaling+: { minReplicaCount: minReplicaCount } } },
      // preserveReplicas gives you the option to migrate from non-autoscaled to autoscaled deployments without losing replicas. When set to true, the replica fields in the component will be left intact. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
      //
      // Default: `false`
      withPreserveReplicas(preserveReplicas): { ruler+: { kedaAutoscaling+: { preserveReplicas: preserveReplicas } } },
      // Target CPU utilization percentage for KEDA autoscaling. This controls the headroom each pod has compared to its current usage. targetting lower percentages overprovisions the containers, so they can handle bursts of traffic and tolerate failures without waiting to scale out.
      //
      // Default: `100`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { ruler+: { kedaAutoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // Target memory utilization percentage for KEDA autoscaling. This controls the headroom each pod has compared to its current usage. targetting lower percentages overprovisions the containers, so they can handle bursts of traffic and tolerate failures without waiting to scale out.
      //
      // Default: `100`
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { ruler+: { kedaAutoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { ruler+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { ruler+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { ruler+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { ruler+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { ruler+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { ruler+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { ruler+: { tolerations: std.map(f, super.tolerations) } },
    persistence: {
      withSubPath(subPath): { ruler+: { persistence+: { subPath: subPath } } },
    },
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { ruler+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { ruler+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { ruler+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { ruler+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { ruler+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `45`
      withInitialDelaySeconds(initialDelaySeconds): { ruler+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { ruler+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"128Mi"`
        withMemory(memory): { ruler+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { ruler+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { ruler+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { ruler+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { ruler+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ruler+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { ruler+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { ruler+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { ruler+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { ruler+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { ruler+: { service+: { labels+: labels } } },
      // Default: `"ClusterIP"`
      withType(type): { ruler+: { service+: { type: type } } },
    },
    // Dedicated service account for ruler pods. If not set, the default service account defined at the begining of this file will be used. This service account can be used even if the default one is not set.
    serviceAccount: {
      withAnnotations(annotations): { ruler+: { serviceAccount+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ruler+: { serviceAccount+: { annotations+: annotations } } },
      // Default: `false`
      withCreate(create): { ruler+: { serviceAccount+: { create: create } } },
      withLabels(labels): { ruler+: { serviceAccount+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { ruler+: { serviceAccount+: { labels+: labels } } },
      // Ruler specific service account name. If not set and create is set to true, the default name will be the default mimir service account's name with the "-ruler" suffix.
      //
      // Default: `""`
      withName(name): { ruler+: { serviceAccount+: { name: name } } },
    },
    strategy: {
      rollingUpdate: {
        // Default: `"50%"`
        withMaxSurge(maxSurge): { ruler+: { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `0`
        withMaxUnavailable(maxUnavailable): { ruler+: { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { ruler+: { strategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { ruler+: { strategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { ruler+: { strategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { ruler+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { ruler+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { ruler+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    withAffinity(affinity): { ruler+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { ruler+: { affinity+: affinity } },
    withAnnotations(annotations): { ruler+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ruler+: { annotations+: annotations } },
    // The SecurityContext for ruler containers
    withContainerSecurityContext(containerSecurityContext): { ruler+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for ruler containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { ruler+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { ruler+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { ruler+: { dnsConfig+: dnsConfig } },
    // Default: `true`
    withEnabled(enabled): { ruler+: { enabled: enabled } },
    withEnv(env): { ruler+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { ruler+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { ruler+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { ruler+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { ruler+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { ruler+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { ruler+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { ruler+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { ruler+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { ruler+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { ruler+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { ruler+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Allows to override the container image of the ruler component. When set it takes precedence over what is defined in global "image".
    withImage(image): { ruler+: { image: image } },
    withInitContainers(initContainers): { ruler+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { ruler+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    withKedaAutoscaling(kedaAutoscaling): { ruler+: { kedaAutoscaling: kedaAutoscaling } },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    //
    // **Note:** This function merges passed data with existing values
    withKedaAutoscalingMixin(kedaAutoscaling): { ruler+: { kedaAutoscaling+: kedaAutoscaling } },
    // Size in bytes of the memory ballast (-mem-ballast-size-bytes). The ballast reduces GC frequency and CPU usage around ruler start and rollouts. It must be smaller than any GOMEMLIMIT set on the ruler, otherwise the GC thrashes permanently. Set to 0 to disable the ballast.
    //
    // Default: `1073741824`
    withMemBallastSizeBytes(memBallastSizeBytes): { ruler+: { memBallastSizeBytes: memBallastSizeBytes } },
    withNodeSelector(nodeSelector): { ruler+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { ruler+: { nodeSelector+: nodeSelector } },
    withPersistence(persistence): { ruler+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { ruler+: { persistence+: persistence } },
    withPodAnnotations(podAnnotations): { ruler+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { ruler+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { ruler+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { ruler+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { ruler+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { ruler+: { podLabels+: podLabels } },
    withReadinessProbe(readinessProbe): { ruler+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { ruler+: { readinessProbe+: readinessProbe } },
    // This is useful for isolating the ruler queries from other queriers (api/grafana).
    //
    // Default: `false`
    withRemoteEvaluationDedicatedQueryPath(remoteEvaluationDedicatedQueryPath): { ruler+: { remoteEvaluationDedicatedQueryPath: remoteEvaluationDedicatedQueryPath } },
    // Default: `1`
    withReplicas(replicas): { ruler+: { replicas: replicas } },
    withResources(resources): { ruler+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { ruler+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { ruler+: { revisionHistoryLimit: revisionHistoryLimit } },
    // SecurityContext override for ruler pods
    withSecurityContext(securityContext): { ruler+: { securityContext: securityContext } },
    // SecurityContext override for ruler pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { ruler+: { securityContext+: securityContext } },
    withService(service): { ruler+: { service: service } },
    // Dedicated service account for ruler pods. If not set, the default service account defined at the begining of this file will be used. This service account can be used even if the default one is not set.
    withServiceAccount(serviceAccount): { ruler+: { serviceAccount: serviceAccount } },
    // Dedicated service account for ruler pods. If not set, the default service account defined at the begining of this file will be used. This service account can be used even if the default one is not set.
    //
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { ruler+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { ruler+: { service+: service } },
    withStrategy(strategy): { ruler+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { ruler+: { strategy+: strategy } },
    // Default: `600`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { ruler+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { ruler+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { ruler+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { ruler+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { ruler+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  // Only deployed if .Values.ruler.remoteEvaluationDedicatedQueryPath
  rulerQuerier: {
    // The SecurityContext for ruler-querier containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { ruler_querier+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { ruler_querier+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { ruler_querier+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { ruler_querier+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { ruler_querier+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { ruler_querier+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { ruler_querier+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    kedaAutoscaling: {
      behavior: {
        scaleDown: {
          // Transforms each element using the function f.
          mapPolicies(f): { ruler_querier+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies: std.map(f, super.policies) } } } } },
          // Helpers to construct a single item of `policies`.
          policies: {
            // Default: `120`
            withPeriodSeconds(periodSeconds): { periodSeconds: periodSeconds },
            // Default: `"Percent"`
            withType(type): { type: type },
            // Default: `10`
            withValue(value): { value: value },
          },
          withPolicies(policies): { ruler_querier+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies: if std.isArray(v=policies) then policies else [policies] } } } } },
          // **Note:** This function appends passed data to existing values
          withPoliciesMixin(policies): { ruler_querier+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies+: if std.isArray(v=policies) then policies else [policies] } } } } },
          // Default: `600`
          withStabilizationWindowSeconds(stabilizationWindowSeconds): { ruler_querier+: { kedaAutoscaling+: { behavior+: { scaleDown+: { stabilizationWindowSeconds: stabilizationWindowSeconds } } } } },
        },
        scaleUp: {
          // Transforms each element using the function f.
          mapPolicies(f): { ruler_querier+: { kedaAutoscaling+: { behavior+: { scaleUp+: { policies: std.map(f, super.policies) } } } } },
          // Helpers to construct a single item of `policies`.
          policies: {
            withPeriodSeconds(periodSeconds): { periodSeconds: periodSeconds },
            withType(type): { type: type },
            withValue(value): { value: value },
          },
          withPolicies(policies): { ruler_querier+: { kedaAutoscaling+: { behavior+: { scaleUp+: { policies: if std.isArray(v=policies) then policies else [policies] } } } } },
          // **Note:** This function appends passed data to existing values
          withPoliciesMixin(policies): { ruler_querier+: { kedaAutoscaling+: { behavior+: { scaleUp+: { policies+: if std.isArray(v=policies) then policies else [policies] } } } } },
          // Default: `60`
          withStabilizationWindowSeconds(stabilizationWindowSeconds): { ruler_querier+: { kedaAutoscaling+: { behavior+: { scaleUp+: { stabilizationWindowSeconds: stabilizationWindowSeconds } } } } },
        },
        withScaleDown(scaleDown): { ruler_querier+: { kedaAutoscaling+: { behavior+: { scaleDown: scaleDown } } } },
        // **Note:** This function merges passed data with existing values
        withScaleDownMixin(scaleDown): { ruler_querier+: { kedaAutoscaling+: { behavior+: { scaleDown+: scaleDown } } } },
        withScaleUp(scaleUp): { ruler_querier+: { kedaAutoscaling+: { behavior+: { scaleUp: scaleUp } } } },
        // **Note:** This function merges passed data with existing values
        withScaleUpMixin(scaleUp): { ruler_querier+: { kedaAutoscaling+: { behavior+: { scaleUp+: scaleUp } } } },
      },
      withBehavior(behavior): { ruler_querier+: { kedaAutoscaling+: { behavior: behavior } } },
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { ruler_querier+: { kedaAutoscaling+: { behavior+: behavior } } },
      // Default: `false`
      withEnabled(enabled): { ruler_querier+: { kedaAutoscaling+: { enabled: enabled } } },
      // Default: `10`
      withMaxReplicaCount(maxReplicaCount): { ruler_querier+: { kedaAutoscaling+: { maxReplicaCount: maxReplicaCount } } },
      // Default: `1`
      withMinReplicaCount(minReplicaCount): { ruler_querier+: { kedaAutoscaling+: { minReplicaCount: minReplicaCount } } },
      // preserveReplicas gives you the option to migrate from non-autoscaled to autoscaled deployments without losing replicas. When set to true, the replica fields in the component will be left intact. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
      //
      // Default: `false`
      withPreserveReplicas(preserveReplicas): { ruler_querier+: { kedaAutoscaling+: { preserveReplicas: preserveReplicas } } },
      // Default: `12`
      withQuerySchedulerInflightRequestsThreshold(querySchedulerInflightRequestsThreshold): { ruler_querier+: { kedaAutoscaling+: { querySchedulerInflightRequestsThreshold: querySchedulerInflightRequestsThreshold } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { ruler_querier+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { ruler_querier+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { ruler_querier+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { ruler_querier+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { ruler_querier+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { ruler_querier+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { ruler_querier+: { tolerations: std.map(f, super.tolerations) } },
    persistence: {
      withSubPath(subPath): { ruler_querier+: { persistence+: { subPath: subPath } } },
    },
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { ruler_querier+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { ruler_querier+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { ruler_querier+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { ruler_querier+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { ruler_querier+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `45`
      withInitialDelaySeconds(initialDelaySeconds): { ruler_querier+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { ruler_querier+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"128Mi"`
        withMemory(memory): { ruler_querier+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { ruler_querier+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { ruler_querier+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { ruler_querier+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { ruler_querier+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ruler_querier+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { ruler_querier+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { ruler_querier+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { ruler_querier+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { ruler_querier+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { ruler_querier+: { service+: { labels+: labels } } },
      // Default: `"ClusterIP"`
      withType(type): { ruler_querier+: { service+: { type: type } } },
    },
    strategy: {
      rollingUpdate: {
        // Default: `"15%"`
        withMaxSurge(maxSurge): { ruler_querier+: { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `0`
        withMaxUnavailable(maxUnavailable): { ruler_querier+: { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { ruler_querier+: { strategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { ruler_querier+: { strategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { ruler_querier+: { strategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { ruler_querier+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { ruler_querier+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { ruler_querier+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    withAffinity(affinity): { ruler_querier+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { ruler_querier+: { affinity+: affinity } },
    withAnnotations(annotations): { ruler_querier+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ruler_querier+: { annotations+: annotations } },
    // The SecurityContext for ruler-querier containers
    withContainerSecurityContext(containerSecurityContext): { ruler_querier+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for ruler-querier containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { ruler_querier+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { ruler_querier+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { ruler_querier+: { dnsConfig+: dnsConfig } },
    withEnv(env): { ruler_querier+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { ruler_querier+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { ruler_querier+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { ruler_querier+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { ruler_querier+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { ruler_querier+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { ruler_querier+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { ruler_querier+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { ruler_querier+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { ruler_querier+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { ruler_querier+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { ruler_querier+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Allows to override the container image of the ruler-querier component. When set it takes precedence over what is defined in global "image".
    withImage(image): { ruler_querier+: { image: image } },
    withInitContainers(initContainers): { ruler_querier+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { ruler_querier+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    withKedaAutoscaling(kedaAutoscaling): { ruler_querier+: { kedaAutoscaling: kedaAutoscaling } },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    //
    // **Note:** This function merges passed data with existing values
    withKedaAutoscalingMixin(kedaAutoscaling): { ruler_querier+: { kedaAutoscaling+: kedaAutoscaling } },
    withNodeSelector(nodeSelector): { ruler_querier+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { ruler_querier+: { nodeSelector+: nodeSelector } },
    withPersistence(persistence): { ruler_querier+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { ruler_querier+: { persistence+: persistence } },
    withPodAnnotations(podAnnotations): { ruler_querier+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { ruler_querier+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { ruler_querier+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { ruler_querier+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { ruler_querier+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { ruler_querier+: { podLabels+: podLabels } },
    // The name of the PriorityClass for ruler-querier pods
    withPriorityClassName(priorityClassName): { ruler_querier+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { ruler_querier+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { ruler_querier+: { readinessProbe+: readinessProbe } },
    // Default: `2`
    withReplicas(replicas): { ruler_querier+: { replicas: replicas } },
    withResources(resources): { ruler_querier+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { ruler_querier+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { ruler_querier+: { revisionHistoryLimit: revisionHistoryLimit } },
    // SecurityContext override for ruler-querier pods
    withSecurityContext(securityContext): { ruler_querier+: { securityContext: securityContext } },
    // SecurityContext override for ruler-querier pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { ruler_querier+: { securityContext+: securityContext } },
    withService(service): { ruler_querier+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { ruler_querier+: { service+: service } },
    withStrategy(strategy): { ruler_querier+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { ruler_querier+: { strategy+: strategy } },
    // Default: `180`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { ruler_querier+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { ruler_querier+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { ruler_querier+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { ruler_querier+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { ruler_querier+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  // Only deployed if .Values.ruler.remoteEvaluationDedicatedQueryPath
  rulerQueryFrontend: {
    // The SecurityContext for ruler-query-frontend containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { ruler_query_frontend+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { ruler_query_frontend+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { ruler_query_frontend+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { ruler_query_frontend+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { ruler_query_frontend+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { ruler_query_frontend+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { ruler_query_frontend+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    kedaAutoscaling: {
      behavior: {
        scaleDown: {
          // Transforms each element using the function f.
          mapPolicies(f): { ruler_query_frontend+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies: std.map(f, super.policies) } } } } },
          // Helpers to construct a single item of `policies`.
          policies: {
            // Default: `60`
            withPeriodSeconds(periodSeconds): { periodSeconds: periodSeconds },
            // Default: `"Percent"`
            withType(type): { type: type },
            // Default: `10`
            withValue(value): { value: value },
          },
          withPolicies(policies): { ruler_query_frontend+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies: if std.isArray(v=policies) then policies else [policies] } } } } },
          // **Note:** This function appends passed data to existing values
          withPoliciesMixin(policies): { ruler_query_frontend+: { kedaAutoscaling+: { behavior+: { scaleDown+: { policies+: if std.isArray(v=policies) then policies else [policies] } } } } },
        },
        withScaleDown(scaleDown): { ruler_query_frontend+: { kedaAutoscaling+: { behavior+: { scaleDown: scaleDown } } } },
        // **Note:** This function merges passed data with existing values
        withScaleDownMixin(scaleDown): { ruler_query_frontend+: { kedaAutoscaling+: { behavior+: { scaleDown+: scaleDown } } } },
      },
      withBehavior(behavior): { ruler_query_frontend+: { kedaAutoscaling+: { behavior: behavior } } },
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { ruler_query_frontend+: { kedaAutoscaling+: { behavior+: behavior } } },
      // Default: `false`
      withEnabled(enabled): { ruler_query_frontend+: { kedaAutoscaling+: { enabled: enabled } } },
      // Default: `10`
      withMaxReplicaCount(maxReplicaCount): { ruler_query_frontend+: { kedaAutoscaling+: { maxReplicaCount: maxReplicaCount } } },
      // Default: `1`
      withMinReplicaCount(minReplicaCount): { ruler_query_frontend+: { kedaAutoscaling+: { minReplicaCount: minReplicaCount } } },
      // preserveReplicas gives you the option to migrate from non-autoscaled to autoscaled deployments without losing replicas. When set to true, the replica fields in the component will be left intact. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
      //
      // Default: `false`
      withPreserveReplicas(preserveReplicas): { ruler_query_frontend+: { kedaAutoscaling+: { preserveReplicas: preserveReplicas } } },
      // Target CPU utilization percentage for KEDA autoscaling. This controls the headroom each pod has compared to its current usage. targetting lower percentages overprovisions the containers, so they can handle bursts of traffic and tolerate failures without waiting to scale out.
      //
      // Default: `75`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { ruler_query_frontend+: { kedaAutoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // Target memory utilization percentage for KEDA autoscaling. This controls the headroom each pod has compared to its current usage. targetting lower percentages overprovisions the containers, so they can handle bursts of traffic and tolerate failures without waiting to scale out.
      //
      // Default: `100`
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { ruler_query_frontend+: { kedaAutoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { ruler_query_frontend+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { ruler_query_frontend+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { ruler_query_frontend+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { ruler_query_frontend+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { ruler_query_frontend+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { ruler_query_frontend+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { ruler_query_frontend+: { tolerations: std.map(f, super.tolerations) } },
    persistence: {
      withSubPath(subPath): { ruler_query_frontend+: { persistence+: { subPath: subPath } } },
    },
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { ruler_query_frontend+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { ruler_query_frontend+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { ruler_query_frontend+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { ruler_query_frontend+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { ruler_query_frontend+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `45`
      withInitialDelaySeconds(initialDelaySeconds): { ruler_query_frontend+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { ruler_query_frontend+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"128Mi"`
        withMemory(memory): { ruler_query_frontend+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { ruler_query_frontend+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { ruler_query_frontend+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { ruler_query_frontend+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { ruler_query_frontend+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ruler_query_frontend+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { ruler_query_frontend+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { ruler_query_frontend+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { ruler_query_frontend+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { ruler_query_frontend+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { ruler_query_frontend+: { service+: { labels+: labels } } },
      // Default: `"ClusterIP"`
      withType(type): { ruler_query_frontend+: { service+: { type: type } } },
    },
    strategy: {
      rollingUpdate: {
        // Default: `"15%"`
        withMaxSurge(maxSurge): { ruler_query_frontend+: { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `0`
        withMaxUnavailable(maxUnavailable): { ruler_query_frontend+: { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { ruler_query_frontend+: { strategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { ruler_query_frontend+: { strategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { ruler_query_frontend+: { strategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { ruler_query_frontend+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { ruler_query_frontend+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { ruler_query_frontend+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    withAffinity(affinity): { ruler_query_frontend+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { ruler_query_frontend+: { affinity+: affinity } },
    withAnnotations(annotations): { ruler_query_frontend+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ruler_query_frontend+: { annotations+: annotations } },
    // The SecurityContext for ruler-query-frontend containers
    withContainerSecurityContext(containerSecurityContext): { ruler_query_frontend+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for ruler-query-frontend containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { ruler_query_frontend+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { ruler_query_frontend+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { ruler_query_frontend+: { dnsConfig+: dnsConfig } },
    withEnv(env): { ruler_query_frontend+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { ruler_query_frontend+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { ruler_query_frontend+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { ruler_query_frontend+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { ruler_query_frontend+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { ruler_query_frontend+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { ruler_query_frontend+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { ruler_query_frontend+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { ruler_query_frontend+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { ruler_query_frontend+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { ruler_query_frontend+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { ruler_query_frontend+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Allows to override the container image of the ruler-query-frontend component. When set it takes precedence over what is defined in global "image".
    withImage(image): { ruler_query_frontend+: { image: image } },
    withInitContainers(initContainers): { ruler_query_frontend+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { ruler_query_frontend+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    withKedaAutoscaling(kedaAutoscaling): { ruler_query_frontend+: { kedaAutoscaling: kedaAutoscaling } },
    // [Experimental] Configure autoscaling via KEDA (https://keda.sh). This requires having KEDA already installed in the Kubernetes cluster. The metrics for scaling are read according to top-level kedaAutoscaling.prometheusAddress (defaulting to metamonitoring remote-write destination). Basic auth and extra HTTP headers from metaMonitoring are ignored, please use customHeaders. The remote URL is used even if metamonitoring is disabled. For more details about migrating to autoscaling, refer to https://grafana.com/docs/helm-charts/mimir-distributed/latest/configure/configure-autoscaling/#migrate-existing-deployments
    //
    // **Note:** This function merges passed data with existing values
    withKedaAutoscalingMixin(kedaAutoscaling): { ruler_query_frontend+: { kedaAutoscaling+: kedaAutoscaling } },
    withNodeSelector(nodeSelector): { ruler_query_frontend+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { ruler_query_frontend+: { nodeSelector+: nodeSelector } },
    withPersistence(persistence): { ruler_query_frontend+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { ruler_query_frontend+: { persistence+: persistence } },
    withPodAnnotations(podAnnotations): { ruler_query_frontend+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { ruler_query_frontend+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { ruler_query_frontend+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { ruler_query_frontend+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { ruler_query_frontend+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { ruler_query_frontend+: { podLabels+: podLabels } },
    // The name of the PriorityClass for ruler-query-frontend pods
    withPriorityClassName(priorityClassName): { ruler_query_frontend+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { ruler_query_frontend+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { ruler_query_frontend+: { readinessProbe+: readinessProbe } },
    // Default: `1`
    withReplicas(replicas): { ruler_query_frontend+: { replicas: replicas } },
    withResources(resources): { ruler_query_frontend+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { ruler_query_frontend+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { ruler_query_frontend+: { revisionHistoryLimit: revisionHistoryLimit } },
    // SecurityContext override for query-fronted pods
    withSecurityContext(securityContext): { ruler_query_frontend+: { securityContext: securityContext } },
    // SecurityContext override for query-fronted pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { ruler_query_frontend+: { securityContext+: securityContext } },
    withService(service): { ruler_query_frontend+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { ruler_query_frontend+: { service+: service } },
    withStrategy(strategy): { ruler_query_frontend+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { ruler_query_frontend+: { strategy+: strategy } },
    // Default: `390`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { ruler_query_frontend+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { ruler_query_frontend+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { ruler_query_frontend+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { ruler_query_frontend+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { ruler_query_frontend+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  // Only deployed if .Values.ruler.remoteEvaluationDedicatedQueryPath
  rulerQueryScheduler: {
    // The SecurityContext for ruler-query-scheduler containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { ruler_query_scheduler+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { ruler_query_scheduler+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { ruler_query_scheduler+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { ruler_query_scheduler+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { ruler_query_scheduler+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { ruler_query_scheduler+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { ruler_query_scheduler+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { ruler_query_scheduler+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { ruler_query_scheduler+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { ruler_query_scheduler+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { ruler_query_scheduler+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { ruler_query_scheduler+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { ruler_query_scheduler+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { ruler_query_scheduler+: { tolerations: std.map(f, super.tolerations) } },
    persistence: {
      withSubPath(subPath): { ruler_query_scheduler+: { persistence+: { subPath: subPath } } },
    },
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { ruler_query_scheduler+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { ruler_query_scheduler+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { ruler_query_scheduler+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { ruler_query_scheduler+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { ruler_query_scheduler+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `45`
      withInitialDelaySeconds(initialDelaySeconds): { ruler_query_scheduler+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { ruler_query_scheduler+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"128Mi"`
        withMemory(memory): { ruler_query_scheduler+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { ruler_query_scheduler+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { ruler_query_scheduler+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { ruler_query_scheduler+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { ruler_query_scheduler+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { ruler_query_scheduler+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { ruler_query_scheduler+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { ruler_query_scheduler+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { ruler_query_scheduler+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { ruler_query_scheduler+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { ruler_query_scheduler+: { service+: { labels+: labels } } },
      // Default: `"ClusterIP"`
      withType(type): { ruler_query_scheduler+: { service+: { type: type } } },
    },
    strategy: {
      rollingUpdate: {
        // Default: `1`
        withMaxSurge(maxSurge): { ruler_query_scheduler+: { strategy+: { rollingUpdate+: { maxSurge: maxSurge } } } },
        // Default: `0`
        withMaxUnavailable(maxUnavailable): { ruler_query_scheduler+: { strategy+: { rollingUpdate+: { maxUnavailable: maxUnavailable } } } },
      },
      withRollingUpdate(rollingUpdate): { ruler_query_scheduler+: { strategy+: { rollingUpdate: rollingUpdate } } },
      // **Note:** This function merges passed data with existing values
      withRollingUpdateMixin(rollingUpdate): { ruler_query_scheduler+: { strategy+: { rollingUpdate+: rollingUpdate } } },
      // Default: `"RollingUpdate"`
      withType(type): { ruler_query_scheduler+: { strategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { ruler_query_scheduler+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { ruler_query_scheduler+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { ruler_query_scheduler+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    withAffinity(affinity): { ruler_query_scheduler+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { ruler_query_scheduler+: { affinity+: affinity } },
    withAnnotations(annotations): { ruler_query_scheduler+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ruler_query_scheduler+: { annotations+: annotations } },
    // The SecurityContext for ruler-query-scheduler containers
    withContainerSecurityContext(containerSecurityContext): { ruler_query_scheduler+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for ruler-query-scheduler containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { ruler_query_scheduler+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { ruler_query_scheduler+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { ruler_query_scheduler+: { dnsConfig+: dnsConfig } },
    withEnv(env): { ruler_query_scheduler+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { ruler_query_scheduler+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { ruler_query_scheduler+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { ruler_query_scheduler+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { ruler_query_scheduler+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { ruler_query_scheduler+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { ruler_query_scheduler+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { ruler_query_scheduler+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { ruler_query_scheduler+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { ruler_query_scheduler+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { ruler_query_scheduler+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { ruler_query_scheduler+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Allows to override the container image of the ruler-query-scheduler component. When set it takes precedence over what is defined in global "image".
    withImage(image): { ruler_query_scheduler+: { image: image } },
    withInitContainers(initContainers): { ruler_query_scheduler+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { ruler_query_scheduler+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withNodeSelector(nodeSelector): { ruler_query_scheduler+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { ruler_query_scheduler+: { nodeSelector+: nodeSelector } },
    withPersistence(persistence): { ruler_query_scheduler+: { persistence: persistence } },
    // **Note:** This function merges passed data with existing values
    withPersistenceMixin(persistence): { ruler_query_scheduler+: { persistence+: persistence } },
    withPodAnnotations(podAnnotations): { ruler_query_scheduler+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { ruler_query_scheduler+: { podAnnotations+: podAnnotations } },
    withPodDisruptionBudget(podDisruptionBudget): { ruler_query_scheduler+: { podDisruptionBudget: podDisruptionBudget } },
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { ruler_query_scheduler+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { ruler_query_scheduler+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { ruler_query_scheduler+: { podLabels+: podLabels } },
    // The name of the PriorityClass for ruler-query-scheduler pods
    withPriorityClassName(priorityClassName): { ruler_query_scheduler+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { ruler_query_scheduler+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { ruler_query_scheduler+: { readinessProbe+: readinessProbe } },
    // Default: `2`
    withReplicas(replicas): { ruler_query_scheduler+: { replicas: replicas } },
    withResources(resources): { ruler_query_scheduler+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { ruler_query_scheduler+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { ruler_query_scheduler+: { revisionHistoryLimit: revisionHistoryLimit } },
    // SecurityContext override for ruler-query-scheduler pods
    withSecurityContext(securityContext): { ruler_query_scheduler+: { securityContext: securityContext } },
    // SecurityContext override for ruler-query-scheduler pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { ruler_query_scheduler+: { securityContext+: securityContext } },
    withService(service): { ruler_query_scheduler+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { ruler_query_scheduler+: { service+: service } },
    withStrategy(strategy): { ruler_query_scheduler+: { strategy: strategy } },
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { ruler_query_scheduler+: { strategy+: strategy } },
    // Default: `180`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { ruler_query_scheduler+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { ruler_query_scheduler+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { ruler_query_scheduler+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    withTopologySpreadConstraints(topologySpreadConstraints): { ruler_query_scheduler+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { ruler_query_scheduler+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  serviceAccount: {
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Whether to create a service account or not. In case 'create' is false, do set 'name' to an existing service account name.
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    withLabels(labels): { serviceAccount+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { serviceAccount+: { labels+: labels } },
    // Override for the generated service account name.
    withName(name): { serviceAccount+: { name: name } },
  },
  smokeTest: {
    // Transforms each element using the function f.
    mapEnv(f): { smoke_test+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { smoke_test+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { smoke_test+: { initContainers: std.map(f, super.initContainers) } },
    withAnnotations(annotations): { smoke_test+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { smoke_test+: { annotations+: annotations } },
    // Controls the backoffLimit on the Kubernetes Job. The Job is marked as failed after that many retries.
    //
    // Default: `5`
    withBackoffLimit(backoffLimit): { smoke_test+: { backoffLimit: backoffLimit } },
    withDnsConfig(dnsConfig): { smoke_test+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { smoke_test+: { dnsConfig+: dnsConfig } },
    withEnv(env): { smoke_test+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { smoke_test+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { smoke_test+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { smoke_test+: { extraArgs+: extraArgs } },
    withExtraEnvFrom(extraEnvFrom): { smoke_test+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { smoke_test+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Allows to override the container image of the smoke-test component. When set it takes precedence over what is defined in global "image".
    withImage(image): { smoke_test+: { image: image } },
    withInitContainers(initContainers): { smoke_test+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { smoke_test+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // The name of the PriorityClass for smoke-test pods
    withPriorityClassName(priorityClassName): { smoke_test+: { priorityClassName: priorityClassName } },
    withResources(resources): { smoke_test+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { smoke_test+: { resources+: resources } },
    // Default: `""`
    withTenantId(tenantId): { smoke_test+: { tenantId: tenantId } },
  },
  storeGateway: {
    // The SecurityContext for store-gateway containers
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { store_gateway+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { store_gateway+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { store_gateway+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { store_gateway+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { store_gateway+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { store_gateway+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { store_gateway+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { store_gateway+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { store_gateway+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { store_gateway+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { store_gateway+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { store_gateway+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { store_gateway+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { store_gateway+: { tolerations: std.map(f, super.tolerations) } },
    persistentVolume: {
      // Transforms each element using the function f.
      mapAccessModes(f): { store_gateway+: { persistentVolume+: { accessModes: std.map(f, super.accessModes) } } },
      withAccessModes(accessModes): { store_gateway+: { persistentVolume+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      // **Note:** This function appends passed data to existing values
      withAccessModesMixin(accessModes): { store_gateway+: { persistentVolume+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } },
      withAnnotations(annotations): { store_gateway+: { persistentVolume+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { store_gateway+: { persistentVolume+: { annotations+: annotations } } },
      withEmptyDir(emptyDir): { store_gateway+: { persistentVolume+: { emptyDir: emptyDir } } },
      // **Note:** This function merges passed data with existing values
      withEmptyDirMixin(emptyDir): { store_gateway+: { persistentVolume+: { emptyDir+: emptyDir } } },
      // Enable StatefulSetAutoDeletePVC feature https://kubernetes.io/docs/concepts/workloads/controllers/statefulset/#persistentvolumeclaim-retention
      //
      // Default: `false`
      withEnableRetentionPolicy(enableRetentionPolicy): { store_gateway+: { persistentVolume+: { enableRetentionPolicy: enableRetentionPolicy } } },
      // Default: `true`
      withEnabled(enabled): { store_gateway+: { persistentVolume+: { enabled: enabled } } },
      withLabels(labels): { store_gateway+: { persistentVolume+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { store_gateway+: { persistentVolume+: { labels+: labels } } },
      // Default: `"storage"`
      withName(name): { store_gateway+: { persistentVolume+: { name: name } } },
      // Default: `"2Gi"`
      withSize(size): { store_gateway+: { persistentVolume+: { size: size } } },
      // Default: `""`
      withSubPath(subPath): { store_gateway+: { persistentVolume+: { subPath: subPath } } },
      // Default: `"Retain"`
      withWhenDeleted(whenDeleted): { store_gateway+: { persistentVolume+: { whenDeleted: whenDeleted } } },
      // Default: `"Retain"`
      withWhenScaled(whenScaled): { store_gateway+: { persistentVolume+: { whenScaled: whenScaled } } },
    },
    // Pod Disruption Budget for store-gateway, this will be applied across availability zones to prevent losing redundancy
    podDisruptionBudget: {
      // Default: `1`
      withMaxUnavailable(maxUnavailable): { store_gateway+: { podDisruptionBudget+: { maxUnavailable: maxUnavailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/ready"`
        withPath(path): { store_gateway+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http-metrics"`
        withPort(port): { store_gateway+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      withHttpGet(httpGet): { store_gateway+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { store_gateway+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `60`
      withInitialDelaySeconds(initialDelaySeconds): { store_gateway+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
    },
    resources: {
      requests: {
        // Default: `"100m"`
        withCpu(cpu): { store_gateway+: { resources+: { requests+: { cpu: cpu } } } },
        // Default: `"512Mi"`
        withMemory(memory): { store_gateway+: { resources+: { requests+: { memory: memory } } } },
      },
      withRequests(requests): { store_gateway+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { store_gateway+: { resources+: { requests+: requests } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExtraPorts(f): { store_gateway+: { service+: { extraPorts: std.map(f, super.extraPorts) } } },
      withAnnotations(annotations): { store_gateway+: { service+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { store_gateway+: { service+: { annotations+: annotations } } },
      withExtraPorts(extraPorts): { store_gateway+: { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPortsMixin(extraPorts): { store_gateway+: { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } } },
      // https://kubernetes.io/docs/concepts/services-networking/service-traffic-policy/
      //
      // Default: `"Cluster"`
      withInternalTrafficPolicy(internalTrafficPolicy): { store_gateway+: { service+: { internalTrafficPolicy: internalTrafficPolicy } } },
      withLabels(labels): { store_gateway+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { store_gateway+: { service+: { labels+: labels } } },
      // https://kubernetes.io/docs/concepts/services-networking/service/#traffic-distribution Note: This service is not responsible for read path traffic.
      //
      // Default: `""`
      withTrafficDistribution(trafficDistribution): { store_gateway+: { service+: { trafficDistribution: trafficDistribution } } },
      // Default: `"ClusterIP"`
      withType(type): { store_gateway+: { service+: { type: type } } },
    },
    // updateStrategy of the store-gateway statefulset. This is ignored when store_gateway.zoneAwareReplication.enabled=true.
    strategy: {
      // Default: `"RollingUpdate"`
      withType(type): { store_gateway+: { strategy+: { type: type } } },
    },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services. It is recommended to replace this with requiredDuringSchedulingIgnoredDuringExecution podAntiAffinity rules when deploying to production.
    topologySpreadConstraints: {
      // Default: `1`
      withMaxSkew(maxSkew): { store_gateway+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Default: `"kubernetes.io/hostname"`
      withTopologyKey(topologyKey): { store_gateway+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Default: `"ScheduleAnyway"`
      withWhenUnsatisfiable(whenUnsatisfiable): { store_gateway+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    // Pod affinity settings for the store_gateway. This is ignored when store_gateway.zoneAwareReplication.enabled=true.
    withAffinity(affinity): { store_gateway+: { affinity: affinity } },
    // Pod affinity settings for the store_gateway. This is ignored when store_gateway.zoneAwareReplication.enabled=true.
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { store_gateway+: { affinity+: affinity } },
    withAnnotations(annotations): { store_gateway+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { store_gateway+: { annotations+: annotations } },
    // The SecurityContext for store-gateway containers
    withContainerSecurityContext(containerSecurityContext): { store_gateway+: { containerSecurityContext: containerSecurityContext } },
    // The SecurityContext for store-gateway containers
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { store_gateway+: { containerSecurityContext+: containerSecurityContext } },
    withDnsConfig(dnsConfig): { store_gateway+: { dnsConfig: dnsConfig } },
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { store_gateway+: { dnsConfig+: dnsConfig } },
    // Whether to render the manifests related to the store-gateway component.
    //
    // Default: `true`
    withEnabled(enabled): { store_gateway+: { enabled: enabled } },
    withEnv(env): { store_gateway+: { env: if std.isArray(v=env) then env else [env] } },
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { store_gateway+: { env+: if std.isArray(v=env) then env else [env] } },
    withExtraArgs(extraArgs): { store_gateway+: { extraArgs: extraArgs } },
    // **Note:** This function merges passed data with existing values
    withExtraArgsMixin(extraArgs): { store_gateway+: { extraArgs+: extraArgs } },
    withExtraContainers(extraContainers): { store_gateway+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { store_gateway+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withExtraEnvFrom(extraEnvFrom): { store_gateway+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { store_gateway+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    withExtraVolumeMounts(extraVolumeMounts): { store_gateway+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { store_gateway+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withExtraVolumes(extraVolumes): { store_gateway+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { store_gateway+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // The maximum size of a query response in bytes. Sets max send size for store-gateway and receive size for queriers.
    //
    // Default: `"209715200"`
    withGrpcMaxQueryResponseSizeBytes(grpcMaxQueryResponseSizeBytes): { store_gateway+: { grpcMaxQueryResponseSizeBytes: grpcMaxQueryResponseSizeBytes } },
    // Allows to override the container image of the store-gateway component. When set it takes precedence over what is defined in global "image".
    withImage(image): { store_gateway+: { image: image } },
    withInitContainers(initContainers): { store_gateway+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { store_gateway+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // NodeSelector to pin store-gateway pods to certain set of nodes. This is ignored when store_gateway.zoneAwareReplication.enabled=true.
    withNodeSelector(nodeSelector): { store_gateway+: { nodeSelector: nodeSelector } },
    // NodeSelector to pin store-gateway pods to certain set of nodes. This is ignored when store_gateway.zoneAwareReplication.enabled=true.
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { store_gateway+: { nodeSelector+: nodeSelector } },
    withPersistentVolume(persistentVolume): { store_gateway+: { persistentVolume: persistentVolume } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeMixin(persistentVolume): { store_gateway+: { persistentVolume+: persistentVolume } },
    withPodAnnotations(podAnnotations): { store_gateway+: { podAnnotations: podAnnotations } },
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { store_gateway+: { podAnnotations+: podAnnotations } },
    // Pod Disruption Budget for store-gateway, this will be applied across availability zones to prevent losing redundancy
    withPodDisruptionBudget(podDisruptionBudget): { store_gateway+: { podDisruptionBudget: podDisruptionBudget } },
    // Pod Disruption Budget for store-gateway, this will be applied across availability zones to prevent losing redundancy
    //
    // **Note:** This function merges passed data with existing values
    withPodDisruptionBudgetMixin(podDisruptionBudget): { store_gateway+: { podDisruptionBudget+: podDisruptionBudget } },
    withPodLabels(podLabels): { store_gateway+: { podLabels: podLabels } },
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { store_gateway+: { podLabels+: podLabels } },
    // Management policy for store-gateway pods New variable introduced with Helm chart version 5.1.0. For backwards compatibility it is set to `OrderedReady` On new deployments it is highly recommended to switch it to `Parallel` as this will be the new default from 6.0.0
    //
    // Default: `"OrderedReady"`
    withPodManagementPolicy(podManagementPolicy): { store_gateway+: { podManagementPolicy: podManagementPolicy } },
    // The name of the PriorityClass for store-gateway pods
    withPriorityClassName(priorityClassName): { store_gateway+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { store_gateway+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { store_gateway+: { readinessProbe+: readinessProbe } },
    // Total number of replicas for the store-gateway across all availability zones If store_gateway.zoneAwareReplication.enabled=false, this number is taken as is. Otherwise each zone starts `ceil(replicas / number_of_zones)` number of pods. E.g. if 'replicas' is set to 4 and there are 3 zones, then 4/3=1.33 and after rounding up it means 2 pods per zone are started.
    //
    // Default: `1`
    withReplicas(replicas): { store_gateway+: { replicas: replicas } },
    withResources(resources): { store_gateway+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { store_gateway+: { resources+: resources } },
    withRevisionHistoryLimit(revisionHistoryLimit): { store_gateway+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Optionally set the scheduler for pods of the store-gateway
    //
    // Default: `""`
    withSchedulerName(schedulerName): { store_gateway+: { schedulerName: schedulerName } },
    // SecurityContext override for store-gateway pods
    withSecurityContext(securityContext): { store_gateway+: { securityContext: securityContext } },
    // SecurityContext override for store-gateway pods
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { store_gateway+: { securityContext+: securityContext } },
    withService(service): { store_gateway+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { store_gateway+: { service+: service } },
    // updateStrategy of the store-gateway statefulset. This is ignored when store_gateway.zoneAwareReplication.enabled=true.
    withStrategy(strategy): { store_gateway+: { strategy: strategy } },
    // updateStrategy of the store-gateway statefulset. This is ignored when store_gateway.zoneAwareReplication.enabled=true.
    //
    // **Note:** This function merges passed data with existing values
    withStrategyMixin(strategy): { store_gateway+: { strategy+: strategy } },
    // Default: `120`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { store_gateway+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTolerations(tolerations): { store_gateway+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { store_gateway+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services. It is recommended to replace this with requiredDuringSchedulingIgnoredDuringExecution podAntiAffinity rules when deploying to production.
    withTopologySpreadConstraints(topologySpreadConstraints): { store_gateway+: { topologySpreadConstraints: topologySpreadConstraints } },
    // topologySpreadConstraints allows to customize the default topologySpreadConstraints. This can be either a single dict as shown below or a slice of topologySpreadConstraints. labelSelector is taken from the constraint itself (if it exists) or is generated by the chart using the same selectors as for services. It is recommended to replace this with requiredDuringSchedulingIgnoredDuringExecution podAntiAffinity rules when deploying to production.
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { store_gateway+: { topologySpreadConstraints+: topologySpreadConstraints } },
    // Options to configure zone-aware replication for store-gateway Example configuration with full geographical redundancy: rollout_operator: enabled: true store_gateway: zoneAwareReplication: enabled: true topologyKey: 'kubernetes.io/hostname'  # This generates default anti-affinity rules zones:  # Zone list has to be fully redefined for modification. Update with you actual zones or skip to use logical zones only. - name: zone-a nodeSelector: topology.kubernetes.io/zone: us-central1-a prepareDownscale: true - name: zone-b nodeSelector: topology.kubernetes.io/zone: us-central1-b prepareDownscale: true - name: zone-c nodeSelector: topology.kubernetes.io/zone: us-central1-c prepareDownscale: true
    withZoneAwareReplication(zoneAwareReplication): { store_gateway+: { zoneAwareReplication: zoneAwareReplication } },
    // Options to configure zone-aware replication for store-gateway Example configuration with full geographical redundancy: rollout_operator: enabled: true store_gateway: zoneAwareReplication: enabled: true topologyKey: 'kubernetes.io/hostname'  # This generates default anti-affinity rules zones:  # Zone list has to be fully redefined for modification. Update with you actual zones or skip to use logical zones only. - name: zone-a nodeSelector: topology.kubernetes.io/zone: us-central1-a prepareDownscale: true - name: zone-b nodeSelector: topology.kubernetes.io/zone: us-central1-b prepareDownscale: true - name: zone-c nodeSelector: topology.kubernetes.io/zone: us-central1-c prepareDownscale: true
    //
    // **Note:** This function merges passed data with existing values
    withZoneAwareReplicationMixin(zoneAwareReplication): { store_gateway+: { zoneAwareReplication+: zoneAwareReplication } },
    // Options to configure zone-aware replication for store-gateway Example configuration with full geographical redundancy: rollout_operator: enabled: true store_gateway: zoneAwareReplication: enabled: true topologyKey: 'kubernetes.io/hostname'  # This generates default anti-affinity rules zones:  # Zone list has to be fully redefined for modification. Update with you actual zones or skip to use logical zones only. - name: zone-a nodeSelector: topology.kubernetes.io/zone: us-central1-a prepareDownscale: true - name: zone-b nodeSelector: topology.kubernetes.io/zone: us-central1-b prepareDownscale: true - name: zone-c nodeSelector: topology.kubernetes.io/zone: us-central1-c prepareDownscale: true
    zoneAwareReplication: {
      // Transforms each element using the function f.
      mapZones(f): { store_gateway+: { zoneAwareReplication+: { zones: std.map(f, super.zones) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapZonesByName(name, transformFunc): { store_gateway+: { zoneAwareReplication+: { zones: [if c.name == name then transformFunc(c) else c for c in super.zones] } } },
      // Auxiliary values for migration, see https://grafana.com/docs/helm-charts/mimir-distributed/latest/migration-guides/migrate-from-single-zone-with-helm/
      migration: {
        // Indicate if migration is ongoing for multi zone store-gateway
        //
        // Default: `false`
        withEnabled(enabled): { store_gateway+: { zoneAwareReplication+: { migration+: { enabled: enabled } } } },
        // Enable zone-awareness on the readPath
        //
        // Default: `false`
        withReadPath(readPath): { store_gateway+: { zoneAwareReplication+: { migration+: { readPath: readPath } } } },
      },
      // Enable zone-aware replication for store-gateway
      //
      // Default: `true`
      withEnabled(enabled): { store_gateway+: { zoneAwareReplication+: { enabled: enabled } } },
      // Maximum number of store-gateways that can be unavailable per zone during rollout
      //
      // Default: `50`
      withMaxUnavailable(maxUnavailable): { store_gateway+: { zoneAwareReplication+: { maxUnavailable: maxUnavailable } } },
      // Auxiliary values for migration, see https://grafana.com/docs/helm-charts/mimir-distributed/latest/migration-guides/migrate-from-single-zone-with-helm/
      withMigration(migration): { store_gateway+: { zoneAwareReplication+: { migration: migration } } },
      // Auxiliary values for migration, see https://grafana.com/docs/helm-charts/mimir-distributed/latest/migration-guides/migrate-from-single-zone-with-helm/
      //
      // **Note:** This function merges passed data with existing values
      withMigrationMixin(migration): { store_gateway+: { zoneAwareReplication+: { migration+: migration } } },
      // Minimum time for the rollout operator to wait between store-gateway zone down scales
      //
      // Default: `"30m"`
      withMinTimeBetweenZonesDownscale(minTimeBetweenZonesDownscale): { store_gateway+: { zoneAwareReplication+: { minTimeBetweenZonesDownscale: minTimeBetweenZonesDownscale } } },
      // topologyKey to use in pod anti-affinity. If unset, no anti-affinity rules are generated. If set, the generated anti-affinity rule makes sure that pods from different zones do not mix. E.g.: topologyKey: 'kubernetes.io/hostname'
      withTopologyKey(topologyKey): { store_gateway+: { zoneAwareReplication+: { topologyKey: topologyKey } } },
      // Zone definitions for store-gateway zones. Note: you have to redefine the whole list to change parts as YAML does not allow to modify parts of a list.
      withZones(zones): { store_gateway+: { zoneAwareReplication+: { zones: if std.isArray(v=zones) then zones else [zones] } } },
      // Zone definitions for store-gateway zones. Note: you have to redefine the whole list to change parts as YAML does not allow to modify parts of a list.
      //
      // **Note:** This function appends passed data to existing values
      withZonesMixin(zones): { store_gateway+: { zoneAwareReplication+: { zones+: if std.isArray(v=zones) then zones else [zones] } } },
      // Helpers to construct a single item of `zones`.
      //
      // Zone definitions for store-gateway zones. Note: you have to redefine the whole list to change parts as YAML does not allow to modify parts of a list.
      zones: {
        // downscaleLeader is an Annotation used by the rollout-operator to coordinate downscaling across zones. Set to the StatefulSet name that should lead downscaling for this component (typically the previous zone). Example: "mimir-store-gateway-zone-a" for zone-b, "mimir-store-gateway-zone-b" for zone-c. If undefined or set to null (the default), the previous zone in alphabetical order becomes the leader, but only if both zones set prepareDownscale and rollout_operator.webhooks.enabled is true. Otherwise each zone scales independently. An explicitly set leader is always used. Without the prepare-downscale webhook, this zone then copies the leader's replicas immediately.
        withDownscaleLeader(downscaleLeader): { downscaleLeader: downscaleLeader },
        // extraAffinity adds user defined custom affinity rules (merged with generated rules)
        withExtraAffinity(extraAffinity): { extraAffinity: extraAffinity },
        // extraAffinity adds user defined custom affinity rules (merged with generated rules)
        //
        // **Note:** This function merges passed data with existing values
        withExtraAffinityMixin(extraAffinity): { extraAffinity+: extraAffinity },
        withName(name): { name: name },
        // noDownscale adds a label that can be used by the rollout-operator as documented in the rollout-operator repo: https://github.com/grafana/rollout-operator#webhooks
        withNoDownscale(noDownscale): { noDownscale: noDownscale },
        // nodeselector to restrict where pods of this zone can be placed. E.g.: nodeSelector: topology.kubernetes.io/zone: zone-a
        withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
        // prepareDownscale adds labels and annotations for the rollout-operator to prepare downscaling: https://github.com/grafana/rollout-operator#how-scaling-up-and-down-works
        withPrepareDownscale(prepareDownscale): { prepareDownscale: prepareDownscale },
        // StoreGateway data Persistent Volume Storage Class If defined, storageClassName: <storageClass> If set to "-", then use `storageClassName: ""`, which disables dynamic provisioning If undefined or set to null (the default), then fall back to the value of `store_gateway.persistentVolume.storageClass`.
        withStorageClass(storageClass): { storageClass: storageClass },
        // Persistent Volume VolumeAttributesClass for this zone. If undefined or set to null (the default), then fall back to the component `persistentVolume.volumeAttributesClassName`.
        withVolumeAttributesClassName(volumeAttributesClassName): { volumeAttributesClassName: volumeAttributesClassName },
      },
    },
  },
  vaultAgent: {
    // Path to client CA certificate in Vault
    //
    // Default: `""`
    withCaCertPath(caCertPath): { vaultAgent+: { caCertPath: caCertPath } },
    // Path to client certificate in Vault
    //
    // Default: `""`
    withClientCertPath(clientCertPath): { vaultAgent+: { clientCertPath: clientCertPath } },
    // Path to client key in Vault
    //
    // Default: `""`
    withClientKeyPath(clientKeyPath): { vaultAgent+: { clientKeyPath: clientKeyPath } },
    // Default: `false`
    withEnabled(enabled): { vaultAgent+: { enabled: enabled } },
    // Vault Kubernetes Authentication role
    //
    // Default: `""`
    withRoleName(roleName): { vaultAgent+: { roleName: roleName } },
    // Path to server certificate in Vault
    //
    // Default: `""`
    withServerCertPath(serverCertPath): { vaultAgent+: { serverCertPath: serverCertPath } },
    // Path to server key in Vault
    //
    // Default: `""`
    withServerKeyPath(serverKeyPath): { vaultAgent+: { serverKeyPath: serverKeyPath } },
  },
  withAlertmanager(alertmanager): { alertmanager: alertmanager },
  // **Note:** This function merges passed data with existing values
  withAlertmanagerMixin(alertmanager): { alertmanager+: alertmanager },
  withChunksCache(chunksCache): { 'chunks-cache': chunksCache },
  // **Note:** This function merges passed data with existing values
  withChunksCacheMixin(chunksCache): { 'chunks-cache'+: chunksCache },
  withCompactor(compactor): { compactor: compactor },
  // **Note:** This function merges passed data with existing values
  withCompactorMixin(compactor): { compactor+: compactor },
  // Defines what kind of object stores the configuration, a ConfigMap or a Secret. In order to move sensitive information (such as credentials) from the ConfigMap/Secret to a more secure location (e.g. vault), it is possible to use [environment variables in the configuration](https://grafana.com/docs/mimir/latest/reference-configuration-parameters/#use-environment-variables-in-the-configuration). Such environment variables can be then stored in a separate Secret and injected via the global.extraEnvFrom value. For details about environment injection from a Secret please see [Secrets](https://kubernetes.io/docs/concepts/configuration/secret/#use-case-as-container-environment-variables).
  //
  // Default: `"ConfigMap"`
  withConfigStorageType(configStorageType): { configStorageType: configStorageType },
  // Settings for mimir-continuous-test. This continuously writes and reads metrics from Mimir. https://grafana.com/docs/mimir/latest/manage/tools/mimir-continuous-test/
  withContinuousTest(continuousTest): { continuous_test: continuousTest },
  // Settings for mimir-continuous-test. This continuously writes and reads metrics from Mimir. https://grafana.com/docs/mimir/latest/manage/tools/mimir-continuous-test/
  //
  // **Note:** This function merges passed data with existing values
  withContinuousTestMixin(continuousTest): { continuous_test+: continuousTest },
  withDistributor(distributor): { distributor: distributor },
  // **Note:** This function merges passed data with existing values
  withDistributorMixin(distributor): { distributor+: distributor },
  // Name of the Secret or ConfigMap that contains the configuration (used for naming even if config is internal).
  //
  // Default: `"{{ include \"mimir.resourceName\" (dict \"ctx\" . \"component\" \"config\") }}"`
  withExternalConfigSecretName(externalConfigSecretName): { externalConfigSecretName: externalConfigSecretName },
  // When 'useExternalConfig' is true, then changing 'externalConfigVersion' triggers restart of services - otherwise changes to the configuration cause a restart.
  //
  // Default: `"0"`
  withExternalConfigVersion(externalConfigVersion): { externalConfigVersion: externalConfigVersion },
  // Add dynamic manifests via values. Example: extraObjects: - kind: ConfigMap apiVersion: v1 metadata: name: extra-cm-{{ .Release.Name }} data: | extra.yml: "does-my-install-need-extra-info: true" alternatively, you can use strings, which lets you use the mimir defines: extraObjects: - | kind: ConfigMap apiVersion: v1 metadata: name: extra-cm-{{ .Release.Name }} data: | extra.yml: "{{ include some-mimir-define }}"
  withExtraObjects(extraObjects): { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // Add dynamic manifests via values. Example: extraObjects: - kind: ConfigMap apiVersion: v1 metadata: name: extra-cm-{{ .Release.Name }} data: | extra.yml: "does-my-install-need-extra-info: true" alternatively, you can use strings, which lets you use the mimir defines: extraObjects: - | kind: ConfigMap apiVersion: v1 metadata: name: extra-cm-{{ .Release.Name }} data: | extra.yml: "{{ include some-mimir-define }}"
  //
  // **Note:** This function appends passed data to existing values
  withExtraObjectsMixin(extraObjects): { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // Overrides the chart's computed fullname. Used to change the full prefix of resource names. E.g. myRelease-mimir-ingester-1 to fullnameOverride-ingester-1. Note: Grafana provided dashboards rely on the default naming and will need changes.
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // An nginx reverse proxy deployment that is meant to receive traffic for Mimir.
  withGateway(gateway): { gateway: gateway },
  // An nginx reverse proxy deployment that is meant to receive traffic for Mimir.
  //
  // **Note:** This function merges passed data with existing values
  withGatewayMixin(gateway): { gateway+: gateway },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withGossipRing(gossipRing): { gossip_ring: gossipRing },
  // **Note:** This function merges passed data with existing values
  withGossipRingMixin(gossipRing): { gossip_ring+: gossipRing },
  // Values exposed by the [Grafana agent-operator chart](https://github.com/grafana/helm-charts/blob/main/charts/agent-operator/values.yaml)
  withGrafanaAgentOperator(grafanaAgentOperator): { 'grafana-agent-operator': grafanaAgentOperator },
  // Values exposed by the [Grafana agent-operator chart](https://github.com/grafana/helm-charts/blob/main/charts/agent-operator/values.yaml)
  //
  // **Note:** This function merges passed data with existing values
  withGrafanaAgentOperatorMixin(grafanaAgentOperator): { 'grafana-agent-operator'+: grafanaAgentOperator },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withIndexCache(indexCache): { 'index-cache': indexCache },
  // **Note:** This function merges passed data with existing values
  withIndexCacheMixin(indexCache): { 'index-cache'+: indexCache },
  withIngester(ingester): { ingester: ingester },
  // **Note:** This function merges passed data with existing values
  withIngesterMixin(ingester): { ingester+: ingester },
  // Use either this ingress or the gateway, but not both at once. If you enable this, make sure to disable the gateway's ingress.
  withIngress(ingress): { ingress: ingress },
  // Use either this ingress or the gateway, but not both at once. If you enable this, make sure to disable the gateway's ingress.
  //
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  withKafka(kafka): { kafka: kafka },
  // **Note:** This function merges passed data with existing values
  withKafkaMixin(kafka): { kafka+: kafka },
  // KEDA Autoscaling configuration
  withKedaAutoscaling(kedaAutoscaling): { kedaAutoscaling: kedaAutoscaling },
  // KEDA Autoscaling configuration
  //
  // **Note:** This function merges passed data with existing values
  withKedaAutoscalingMixin(kedaAutoscaling): { kedaAutoscaling+: kedaAutoscaling },
  // Overrides the version used to determine compatibility of resources with the target Kubernetes cluster. This is useful when using `helm template`, because then helm will use the client version of kubectl as the Kubernetes version, which may or may not match your cluster's server version. Example: 'v1.24.4'. Set to null to use the version that helm devises.
  withKubeVersionOverride(kubeVersionOverride): { kubeVersionOverride: kubeVersionOverride },
  withMemcached(memcached): { memcached: memcached },
  withMemcachedExporter(memcachedExporter): { memcachedExporter: memcachedExporter },
  // **Note:** This function merges passed data with existing values
  withMemcachedExporterMixin(memcachedExporter): { memcachedExporter+: memcachedExporter },
  // **Note:** This function merges passed data with existing values
  withMemcachedMixin(memcached): { memcached+: memcached },
  withMetaMonitoring(metaMonitoring): { metaMonitoring: metaMonitoring },
  // **Note:** This function merges passed data with existing values
  withMetaMonitoringMixin(metaMonitoring): { metaMonitoring+: metaMonitoring },
  withMetadataCache(metadataCache): { 'metadata-cache': metadataCache },
  // **Note:** This function merges passed data with existing values
  withMetadataCacheMixin(metadataCache): { 'metadata-cache'+: metadataCache },
  withMimir(mimir): { mimir: mimir },
  // **Note:** This function merges passed data with existing values
  withMimirMixin(mimir): { mimir+: mimir },
  withMinio(minio): { minio: minio },
  // **Note:** This function merges passed data with existing values
  withMinioMixin(minio): { minio+: minio },
  // Overrides the chart's name. Used to change mimir/enterprise-metrics infix in the resource names. E.g. myRelease-mimir-ingester-1 to myRelease-nameOverride-ingester-1. This option is used to align resource names with Cortex, when doing a migration from Cortex to Grafana Mimir. Note: Grafana provided dashboards rely on the default naming and will need changes.
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  withOverridesExporter(overridesExporter): { overrides_exporter: overridesExporter },
  // **Note:** This function merges passed data with existing values
  withOverridesExporterMixin(overridesExporter): { overrides_exporter+: overridesExporter },
  withQuerier(querier): { querier: querier },
  // **Note:** This function merges passed data with existing values
  withQuerierMixin(querier): { querier+: querier },
  withQueryFrontend(queryFrontend): { query_frontend: queryFrontend },
  // **Note:** This function merges passed data with existing values
  withQueryFrontendMixin(queryFrontend): { query_frontend+: queryFrontend },
  withQueryScheduler(queryScheduler): { query_scheduler: queryScheduler },
  // **Note:** This function merges passed data with existing values
  withQuerySchedulerMixin(queryScheduler): { query_scheduler+: queryScheduler },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withResultsCache(resultsCache): { 'results-cache': resultsCache },
  // **Note:** This function merges passed data with existing values
  withResultsCacheMixin(resultsCache): { 'results-cache'+: resultsCache },
  // Setting for the Grafana Rollout Operator https://github.com/grafana/helm-charts/tree/main/charts/rollout-operator
  withRolloutOperator(rolloutOperator): { rollout_operator: rolloutOperator },
  // Setting for the Grafana Rollout Operator https://github.com/grafana/helm-charts/tree/main/charts/rollout-operator
  //
  // **Note:** This function merges passed data with existing values
  withRolloutOperatorMixin(rolloutOperator): { rollout_operator+: rolloutOperator },
  withRuler(ruler): { ruler: ruler },
  // **Note:** This function merges passed data with existing values
  withRulerMixin(ruler): { ruler+: ruler },
  // Only deployed if .Values.ruler.remoteEvaluationDedicatedQueryPath
  withRulerQuerier(rulerQuerier): { ruler_querier: rulerQuerier },
  // Only deployed if .Values.ruler.remoteEvaluationDedicatedQueryPath
  //
  // **Note:** This function merges passed data with existing values
  withRulerQuerierMixin(rulerQuerier): { ruler_querier+: rulerQuerier },
  // Only deployed if .Values.ruler.remoteEvaluationDedicatedQueryPath
  withRulerQueryFrontend(rulerQueryFrontend): { ruler_query_frontend: rulerQueryFrontend },
  // Only deployed if .Values.ruler.remoteEvaluationDedicatedQueryPath
  //
  // **Note:** This function merges passed data with existing values
  withRulerQueryFrontendMixin(rulerQueryFrontend): { ruler_query_frontend+: rulerQueryFrontend },
  // Only deployed if .Values.ruler.remoteEvaluationDedicatedQueryPath
  withRulerQueryScheduler(rulerQueryScheduler): { ruler_query_scheduler: rulerQueryScheduler },
  // Only deployed if .Values.ruler.remoteEvaluationDedicatedQueryPath
  //
  // **Note:** This function merges passed data with existing values
  withRulerQuerySchedulerMixin(rulerQueryScheduler): { ruler_query_scheduler+: rulerQueryScheduler },
  // runtimeConfig provides a reloadable runtime configuration. Changing the runtimeConfig doesn't require a restart of all components. For more infromation see https://grafana.com/docs/mimir/latest/configure/about-runtime-configuration/  Example:  runtimeConfig: ingester_limits: # limits that each ingester replica enforces max_ingestion_rate: 20000 max_series: 1500000 max_tenants: 1000 max_inflight_push_requests: 30000 distributor_limits: # limits that each distributor replica enforces max_ingestion_rate: 20000 max_inflight_push_requests: 30000 max_inflight_push_requests_bytes: 50000000 overrides: tenant-1: # limits for tenant-1 that the whole cluster enforces ingestion_tenant_shard_size: 9 max_global_series_per_user: 1500000 max_fetched_series_per_query: 100000
  withRuntimeConfig(runtimeConfig): { runtimeConfig: runtimeConfig },
  // runtimeConfig provides a reloadable runtime configuration. Changing the runtimeConfig doesn't require a restart of all components. For more infromation see https://grafana.com/docs/mimir/latest/configure/about-runtime-configuration/  Example:  runtimeConfig: ingester_limits: # limits that each ingester replica enforces max_ingestion_rate: 20000 max_series: 1500000 max_tenants: 1000 max_inflight_push_requests: 30000 distributor_limits: # limits that each distributor replica enforces max_ingestion_rate: 20000 max_inflight_push_requests: 30000 max_inflight_push_requests_bytes: 50000000 overrides: tenant-1: # limits for tenant-1 that the whole cluster enforces ingestion_tenant_shard_size: 9 max_global_series_per_user: 1500000 max_fetched_series_per_query: 100000
  //
  // **Note:** This function merges passed data with existing values
  withRuntimeConfigMixin(runtimeConfig): { runtimeConfig+: runtimeConfig },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  withSmokeTest(smokeTest): { smoke_test: smokeTest },
  // **Note:** This function merges passed data with existing values
  withSmokeTestMixin(smokeTest): { smoke_test+: smokeTest },
  withStoreGateway(storeGateway): { store_gateway: storeGateway },
  // **Note:** This function merges passed data with existing values
  withStoreGatewayMixin(storeGateway): { store_gateway+: storeGateway },
  // Configuration is loaded from the secret called 'externalConfigSecretName'. If 'useExternalConfig' is true, then the configuration is not generated, just consumed.
  //
  // Default: `false`
  withUseExternalConfig(useExternalConfig): { useExternalConfig: useExternalConfig },
  withVaultAgent(vaultAgent): { vaultAgent: vaultAgent },
  // **Note:** This function merges passed data with existing values
  withVaultAgentMixin(vaultAgent): { vaultAgent+: vaultAgent },
}
