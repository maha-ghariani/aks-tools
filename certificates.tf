resource "kubectl_manifest" "certificate_app" {
  yaml_body  = file("${path.root}/kubernetes/helm/cert-manager/manifests/app-certificate.yaml")
  depends_on = [kubectl_manifest.cluster_issuer]
}