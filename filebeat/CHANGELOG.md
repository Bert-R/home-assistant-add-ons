<!-- https://developers.home-assistant.io/docs/add-ons/presentation#keeping-a-changelog -->

<!-- Renovate uses the two lines below to add an entry for each update. The latest version must come right after them. -->
<!-- filebeat: 9.6.0 -->
<!-- base image: trixie-2026.12.0 -->

## 2.0.5

- Set the base image in the `Dockerfile` instead of `build.yaml`, to remove a deprecation warning from the Supervisor log. The base image itself is the same.

## 2.0.4

- Use the new name `app_config` for the config folder mapping, to remove a deprecation warning from the Supervisor log. This needs Supervisor 2026.07.1 or later.

## 2.0.3

- Update the base images to trixie-2026.12.0

## 2.0.2

- Warn when `filebeat.yml` is still in the Home Assistant config folder, because the add-on ignores it.
- Update the example journald input to the field names of Filebeat 9. Without this, `service.type` is "Unknown" for every entry. If you copied the example, change your `filebeat.journal.input.yml` in the add-on config folder:
  - In the `dissect` processor that splits the image name, use `field: "container.image.name"` instead of `journald.custom.image_name`, and add `overwrite_keys: true` and the condition `when: contains.container.image.name: ":"`.
  - Replace `syslog.identifier` with `log.syslog.appname`.
  - Put the `include_matches` list under a `match:` key, to remove the deprecation warning.
- The example mapping of image names now works on every architecture and for locally built add-ons, and handles entries that do not come from a container.
- In the example, filter out routine Supervisor messages and the metrics of Filebeat itself, and recognise the `DEBUG` log level.

## 2.0.1

- Fix the example journald input, which sent no logs with Filebeat 9. Filebeat 9 passes `include_matches` to journalctl, which only accepts journal field names, so `syslog.priority=1` fails with "Failed to add match … Invalid argument". If you copied the example, replace the three `syslog.priority=N` lines in `filebeat.journal.input.yml` in the add-on config folder with `PRIORITY=N`. The same applies to any other Filebeat field names you use in `include_matches`.

## 2.0.0

### Breaking changes

- The configuration now lives in the add-on config folder (`/addon_configs/<repository>_filebeat` on the host) instead of the Home Assistant config folder. Existing configuration is copied there on the first start; after that, edits to the old files have no effect.
- Filebeat goes from 8.8.0 to 9.6.0. If you wrote your own configuration, check it against the Filebeat 9 breaking changes.
- The journald input tracks its position in the journal differently, so the first start may send older log entries again.

### Other changes

- Install journalctl, which the journald input requires since Filebeat 8.16
- Stop Filebeat cleanly when the add-on stops
- Only pass the Elasticsearch username and password to Filebeat when they are set
- Verify the checksum of the Filebeat download
- Pin the base image to Debian Trixie 2026.11.1
- Make the example configuration work on amd64 too
- Remove debug output and a duplicate rule in the example configuration
- Fix the link to the example configuration

## 1.0.8

- Remove debug info

## 1.0.7

- Add debug info

## 1.0.6

- Upgrade to Filebeat 8.8.0

## 1.0.5

- Upgrade to Filebeat 8.6.2

## 1.0.4

- Add support for AMD64 and upgrade to 8.6.1

## 1.0.3

- Set ``init`` to ``false``, to startup prevent error.

## 1.0.2

- Upgrade to Filebeat 8.6.0

## 1.0.1

- Upgrade to Filebeat 8.1.1

## 1.0.0

- Initial release
