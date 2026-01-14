#!/bin/bash

kind get clusters | grep muchtodo || kind create cluster --name muchtodo

kubectl apply -f kubernetes/namespace.yaml
kubectl apply -f kubernetes/mongodb/
kubectl apply -f kubernetes/backend/
kubectl apply -f kubernetes/ingress.yaml