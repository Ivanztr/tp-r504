#!/bin/bash

# Arrêt des 3 conteneurs (supprimés automatiquement si --rm était présent)
docker stop nginx1 nginx2 nginx-lb

# Suppression forcée au cas où --rm n'aurait pas été utilisé
docker rm -f nginx1 nginx2 nginx-lb 2>/dev/null

# Suppression du réseau interne
docker network rm tplb
