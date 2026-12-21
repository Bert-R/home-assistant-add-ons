# Home Assistant Add-on: Filebeat

This add-on sends the Home Assistant journal logs to an Elasticsearch server using Filebeat. Running it needs knowledge about Filebeat and Elasticsearch, particularly to initialize Elasticsearch for Filebeat.

## How to use

The Filebeat configuration is read from the file ``filebeat.yml`` in the add-on's own config folder. On the host this is ``/addon_configs/<repository>_filebeat``; inside the add-on it is ``/config``. You can reach it through the Samba share or the File editor add-on, for example. An example configuration is available [here on GitHub](https://github.com/Bert-R/home-assistant-add-ons/tree/main/filebeat/example-config). The example setup uses two configuration files, so changes to the journal input configuration are reloaded automatically.

The configuration screen allows setting the hosts, username and password. These are made available as environment variables (``ELASTICSEARCH_HOSTS``, ``ELASTICSEARCH_USERNAME`` and ``ELASTICSEARCH_PASSWORD``). The username and password are only set when you fill them in.

## Upgrading from version 1.0.x

Up to version 1.0.x, the configuration files were kept in the Home Assistant config folder. On its first start, version 2.0.0 copies ``filebeat.yml`` and the ``filebeat.*.input.yml`` files from there to the add-on config folder, provided that folder has no ``filebeat.yml`` yet. After that, only the copies in the add-on config folder are used, and you can delete the originals.
