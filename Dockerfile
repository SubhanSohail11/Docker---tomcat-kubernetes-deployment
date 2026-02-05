FROM centos:7

ENV TOMCAT_VERSION=10.1.24
ENV CATALINA_HOME=/opt/tomcat
ENV PATH="$CATALINA_HOME/bin:$PATH"

RUN yum -y update && \
    yum -y install java-11-openjdk curl && \
    yum clean all

RUN groupadd --system tomcat && \
    useradd --system --gid tomcat --shell /sbin/nologin --home-dir /opt/tomcat tomcat

RUN curl -fsSL https://dlcdn.apache.org/tomcat/tomcat-10/v${TOMCAT_VERSION}/bin/apache-tomcat-${TOMCAT_VERSION}.tar.gz \
    -o /tmp/tomcat.tar.gz && \
    mkdir -p /opt/tomcat && \
    tar -xzf /tmp/tomcat.tar.gz -C /opt/tomcat --strip-components=1 && \
    rm -f /tmp/tomcat.tar.gz

RUN rm -rf $CATALINA_HOME/webapps/docs \
           $CATALINA_HOME/webapps/examples

RUN chown -R tomcat:tomcat /opt/tomcat

USER tomcat

EXPOSE 8080

CMD ["catalina.sh", "run"]