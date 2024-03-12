# Google Cloud Storage VIM

This is a simple docker image that allows one to mount to a storage bucket in the Google Cloud Platform. VIM is included in the image. If you're connecting with a service account that has the proper access you can edit the text files in place.

## What do you need?

1. You need Google Cloud Storage bucket that you wish to mount.
2. You need a service account that has the proper access to the bucket from #1
3. You need this docker image!

## How to use it.

The way gcsfuse works you will need to run your container in  privileged mode.

```bash
docker run --rm --privileged -e 'KEY_FILE=/etc/gcloud/my-key.json' -e 'BUCKET=my-awesome-bucket' -v ./my-secret-key:/etc/gcloud/my-key.json palehorse/gcp-cs-vim:latest
```

That's it. You should be started in the mounted directory. From there you can access all of the stored blob objects as though they were a file system.

## Options

The following options are available and can be used at the CLI or via a docker compose file

| Variable    | Required | Default Value | Notes |
|-------------|----------|---------------|-------|
| KEY_FILE    | yes      | [null]        | The path to the mounted service account. |
| BUCKET      | yes      | [null]        | The name of the bucket |
| MOUNT_POINT | no       | `/bucket`     | The mount point (folder) for the bucket |

## Docker Compose Example

You can of course do all of this in a docker compose file

File `docker-compose.yml`

```yaml
version: "3"

services:
  editor:
    image: palehorse/gcp-cs-vim:latest
    privileged: true
    environment:
      BUCKET: my-awesome-bucket
      KEY_FILE: /etc/gcp-cs-vim/key.json
    volumes:
      - ./my-secret-key.json:/etc/gcloud/key.json
```

```bash
docker compose run --rm editor
```

