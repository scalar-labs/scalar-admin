# Scalar managed base image:
# - https://github.com/orgs/scalar-labs/packages/container/package/jre21
# You can confirm the digest with:
#   docker buildx imagetools inspect ghcr.io/scalar-labs/jre21:<TAG>
FROM ghcr.io/scalar-labs/jre21:21.0.13.1_2.202612080839@sha256:1b252813381360cc8883efb4d1ed104647b1eea9639c3afbd8842570469f30af

RUN groupadd -r --gid 201 scalar \
 && useradd -r --uid 201 -g scalar -s /usr/sbin/nologin scalar

WORKDIR /scalar

# The path should be relative from build/docker. Running `gradle build`
# (provided by com.palantir.docker plugin) will copy this Dockerfile and
# scalar-admin.tar to build/docker.
ADD ./scalar-admin.tar .

WORKDIR /scalar/scalar-admin

USER 201:201

ENTRYPOINT ["./bin/scalar-admin"]
