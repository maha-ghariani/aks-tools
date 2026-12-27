/*
resource "kubectl_manifest" "externaldns_sercret" {
  yaml_body  = file("${path.root}/kubernetes/helm/external-dns/manifests/secret.yaml")
}

resource "helm_release" "external_dns" {
  name       = "external-dns"
  namespace  = "kube-system"
  chart      = "external-dns"
  repository = "https://kubernetes-sigs.github.io/external-dns"
  version    = "1.20.0" # specify the desired version (omit leading "v" if the repo uses semver)

  values     = [file("${path.module}/kubernetes/helm/external-dns/values.yaml")]
  depends_on = [kubectl_manifest.externaldns_sercret]
}
*/