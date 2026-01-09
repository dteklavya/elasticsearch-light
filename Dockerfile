FROM docker.elastic.co/elasticsearch/elasticsearch:8.15.3

LABEL maintainer="Rajesh Pethe <122471+dteklavya@users.noreply.github.com>"
LABEL original.author="Sanne Grinovero <sanne@redhat.com>"
LABEL source.repository="https://github.com/Sanne/elasticsearch-light-testing"
LABEL fork.repository="https://github.com/YOUR_USERNAME/elasticsearch-light-testing"

# Copy custom configuration files
COPY --chown=elasticsearch:root elasticsearch.yml /usr/share/elasticsearch/config/
COPY --chown=elasticsearch:root jvm.options /usr/share/elasticsearch/config/jvm.options.d/
COPY --chown=elasticsearch:root log4j2.properties /usr/share/elasticsearch/config/

# Create volatile directories for lightweight testing
RUN mkdir -p /usr/share/elasticsearch/volatile/data /usr/share/elasticsearch/volatile/logs && \
    chown -R elasticsearch:root /usr/share/elasticsearch/volatile

# Set environment variables for lightweight operation
ENV ES_JAVA_OPTS="-Xms512m -Xmx512m -Djava.security.manager=allow"
ENV discovery.type=single-node
ENV xpack.security.enabled=false
ENV xpack.security.enrollment.enabled=false
ENV xpack.ml.enabled=false
ENV xpack.watcher.enabled=false

USER elasticsearch

WORKDIR /usr/share/elasticsearch

CMD ["elasticsearch"]
