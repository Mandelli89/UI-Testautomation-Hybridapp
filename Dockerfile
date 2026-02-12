FROM node:20-slim

RUN apt-get update && apt-get install -y \
    openjdk-17-jre-headless \
    && rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
ENV ANDROID_HOME=/android-sdk
ENV PATH=$PATH:$ANDROID_HOME/platform-tools

RUN mkdir -p $ANDROID_HOME/platform-tools \
    && ln -s /bin/true $ANDROID_HOME/platform-tools/adb

WORKDIR /usr/src/app

COPY package.json package-lock.json ./
RUN npm ci
COPY . .

CMD ["npx", "wdio", "run", "wdio.conf.ts"]