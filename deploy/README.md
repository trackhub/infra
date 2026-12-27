# kybectl cheatsheet

# pods
```
kubectl get pods,svc,pvc,secrets -n trackhub

kubectl logs -n trackhub --previous pod/trackhub-api-79b9b5547f-8bvkp

kubectl exec -it -n trackhub trackhub-web-65f49cfb7d-dx24h -- bash
```

# kube apply
```
kubectl apply -f k8s/ -n trackhub
```

# Secret
List secrets

```
kubectl get secret trackhub-api -n trackhub -o jsonpath='{.data}'
kubectl get secret -n trackhub trackhub-api -o json | jq '.data | map_values(@base64d)'
kubectl get secret trackhub-sql -o jsonpath='{.data.MYSQL_ROOT_PASSWORD}' | base64 -d && echo
```

Create secret
```
kubectl create secret generic trackhub-sql -n trackhub \
  --from-literal=MYSQL_ROOT_PASSWORD=<PASSWORD> \
  --from-literal=MYSQL_DATABASE=gps \
  --from-literal=MYSQL_USER=gps \
  --from-literal=MYSQL_PASSWORD=<PASSWORD>
```

update secrets
```
ubectl patch secret trackhub-api -n trackhub \
      -p '{"stringData":{"SQL_PASS":"<PASSWORD>"}}'
```
