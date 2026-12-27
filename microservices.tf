resource "kubectl_manifest" "deployment_app" {
  yaml_body  = file("${path.root}/kubernetes/manifests/microservices/app-deployment.yaml")
}

resource "kubectl_manifest" "service_app" {
  yaml_body  = file("${path.root}/kubernetes/manifests/microservices/app-svc.yaml")
}

resource "kubectl_manifest" "http_route_app" {
  yaml_body  = file("${path.root}/kubernetes/manifests/microservices/app-httproute.yaml")
}

resource "kubectl_manifest" "scaledobject_app" {
  yaml_body  = file("${path.root}/kubernetes/helm/keda/manifests/app-scaledobject.yaml")
}
