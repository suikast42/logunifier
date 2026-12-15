#!/bin/bash

 if [ x"${REGISTRY}" == "x" ]; then
     echo "Build version $BUILD_VERSION push to dockerhub"
     docker  build  .  -t suikast42/logunifier:$BUILD_VERSION
     echo docker push suikast42/logunifier:$BUILD_VERSION
     docker push suikast42/logunifier:$BUILD_VERSION
 else
     echo "Build version $BUILD_VERSION push to $REGISTRY"
     docker  build  .  -t  $REGISTRY/suikast42/logunifier:$BUILD_VERSION
     echo docker push $REGISTRY/suikast42/logunifier:$BUILD_VERSION
     docker push $REGISTRY/suikast42/logunifier:$BUILD_VERSION
 fi



#docker run -d --name logunifier \
#  suikast42/logunifier:$BUILD_VERSION \
#  -loglevel debug \
#  -natsServers 172.21.1.31:4222 \
#  -lokiServers http://172.21.1.31:3100

#docker run -d --name logunifier \
#  -p 3000:3000 \
#  suikast42/logunifier:$BUILD_VERSION \
#  -loglevel debug \
#  -natsServers nats-observability.consul.service:4222 \
#  -lokiServers http://loki.consul.service:3100
