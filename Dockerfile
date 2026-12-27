FROM n8nio/n8n:2.50.20

USER root

# Heroku's container stack leaves no Docker marker, so n8n's v3 Migration Report thinks this is an npm install.
# We do run the official n8nio/n8n image in a container: mark it.
RUN touch /.dockerenv

# RUN cd /usr/local/lib/node_modules/n8n && npm install n8n-nodes-document-generator
# RUN cd /usr/local/lib/node_modules/n8n && npm install @google/earthengine && npm install -g @turf/turf

WORKDIR /home/node/packages/cli
ENTRYPOINT []

# copy start script to container
COPY ./start.sh /

# make the script executable
RUN chmod +x /start.sh

# define execution entrypoint
CMD ["/start.sh"]
