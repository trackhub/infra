# namespace creation
```
kubectl create namespace trackhub
```

# secrets creation from a file
```
kubectl -n "$NAMESPACE" create secret generic trackhub-api-env \
        --from-env-file=config/.env \
        --dry-run=client -o yaml | kubectl apply -f -

```

# List secrets
```
kubectl get secret trackhub-api -n trackhub -o jsonpath='{.data}'
{"PORT":"xxx","SQL_DATABASE":"yyy",.....}
```

# update secrets
```
ubectl patch secret trackhub-api -n trackhub \
      -p '{"stringData":{"SQL_PASS":"PASSSSSSSSS"}}'
```

# SQL secrets
```
kubectl create secret generic trackhub-sql -n trackhub \
  --from-literal=MYSQL_ROOT_PASSWORD=PASSSSSSSSS \
  --from-literal=MYSQL_DATABASE=gps \
  --from-literal=MYSQL_USER=gps \
  --from-literal=MYSQL_PASSWORD=PASSSSSS
```

# Get pods
```
kubectl get pods,svc,pvc,secrets -n trackhub

kubectl logs  -n trackhub --previous pod/trackhub-api-79b9b5547f-8bvkp
```

# kube apply
```
kubectl apply -f k8s/ -n trackhub
```

# Get secret
```
kubectl get secret trackhub-sql -o jsonpath='{.data.MYSQL_ROOT_PASSWORD}' | base64 -d && echo
kubectl get secret -n trackhub trackhub-api -o json | jq '.data | map_values(@base64d)'
```
