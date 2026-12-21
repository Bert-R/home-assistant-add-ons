#!/usr/bin/with-contenv bashio

export ELASTICSEARCH_HOSTS="$(bashio::config 'elasticsearch_hosts')"
if bashio::config.has_value 'elasticsearch_username'; then
    export ELASTICSEARCH_USERNAME="$(bashio::config 'elasticsearch_username')"
fi
if bashio::config.has_value 'elasticsearch_password'; then
    export ELASTICSEARCH_PASSWORD="$(bashio::config 'elasticsearch_password')"
fi

# Up to version 1.0.x the configuration lived in the Home Assistant config folder.
# Copy it once to the add-on config folder, without overwriting anything there.
if [ ! -f /config/filebeat.yml ] && [ -f /homeassistant/filebeat.yml ]; then
    bashio::log.info "Copying the Filebeat configuration from the Home Assistant config folder to the add-on config folder"
    shopt -s nullglob
    cp -n /homeassistant/filebeat.yml /homeassistant/filebeat.*.input.yml /config/
    shopt -u nullglob
fi

if [ -f /homeassistant/filebeat.yml ]; then
    bashio::log.warning "filebeat.yml in the Home Assistant config folder is ignored. The add-on reads its configuration from its own config folder, /addon_configs/${HOSTNAME//-/_} on the host. Delete filebeat.yml and filebeat.*.input.yml from the Home Assistant config folder to remove this warning."
fi

if [ ! -f /config/filebeat.yml ]; then
    bashio::exit.nok "No filebeat.yml found in the add-on config folder"
fi

exec filebeat -e -c /config/filebeat.yml --path.data /data
