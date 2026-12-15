# Changelog

## 1.7.1

- Fix protected file extraction using a shared helper

## 1.7.0

- Use actual file names when constructing rclone file list to support HASS automatic backups

## 1.6.4

- Fix global pip install

## 1.6.3

- Fix paths for timegaps files
- Only run timegaps on protected files used for sync

## 1.6.2

- Make username and password optional 
- Fix protected file filter for real
- Use protected file filter with timegaps
- Make user credentials optional

## 1.6.1

- Fix protected file filter

## 1.6.0

- Bump rclone version to v1.64.2
- Add `protected_only` option to filter out unencrypted backups

## 1.5.5

- Include only `*.tar` files in rclone sync
