resource "kubernetes_namespace" "keda" {
  metadata {
    name = "keda"
  }
}

resource "helm_release" "keda" {
  name       = "keda"
  namespace  = kubernetes_namespace.keda.metadata[0].name
  chart      = "keda"
  repository = "https://kedacore.github.io/charts"
  version    = "2.19.0" # Specify the desired version

  values     = [file("${path.module}/kubernetes/helm/keda/values.yaml")]
  depends_on = [kubernetes_namespace.keda]
}
