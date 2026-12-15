FROM alpine:3.22
RUN apk add --no-cache postgresql17 su-exec
ENV PATH=/usr/libexec/postgresql17:$PATH PGDATA=/var/lib/postgresql/data
COPY words.sql /words.sql
COPY --chmod=755 entrypoint.sh /entrypoint.sh
EXPOSE 5432
STOPSIGNAL SIGINT
ENTRYPOINT ["/entrypoint.sh"]