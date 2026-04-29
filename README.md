# docker-fctl

Isolated test environment for installing and using the legacy `fctl` workflow inside an Ubuntu 22.04 (`jammy`) container.

## Build

```bash
docker build -t docker-fctl:jammy .
```

## Run

```bash
docker run --rm -it \
  -v "$HOME/.ssh:/root/.ssh" \
  docker-fctl:jammy
```

This automatically starts `fctl init`.

If you want to enter a shell instead of starting `fctl` immediately:

```bash
docker run --rm -it \
  -v "$HOME/.ssh:/root/.ssh" \
  --entrypoint bash \
  docker-fctl:jammy
```

## Verify inside the container

```bash
which fctl
fctl --help
cat /root/.ssh/config
```

## SSH with Formant

When the container starts, `fctl init` runs automatically.

Check the version and help:

```bash
fctl version
fctl port-forward --help
```

Recommended method for this setup:

```bash
ssh -o ProxyCommand='fctl port-forward Merritt -r 127.0.0.1 -p 22' gmruser@ignored
```

This works well even if you mount `"$HOME/.ssh:/root/.ssh"` from the host, because it does not depend on a `Host *.formant` entry existing inside the container.

If you want to try other users:

```bash
ssh -o ProxyCommand='fctl port-forward Merritt -r 127.0.0.1 -p 22' formant@ignored
ssh -o ProxyCommand='fctl port-forward Merritt -r 127.0.0.1 -p 22' gmr@ignored
```

If `fctl` is already authenticated, you can also connect to the Formant device using regular SSH:

```bash
ssh <user>@<device-name>.formant
```

Example:

```bash
ssh gmruser@woper.formant
```

The `Host *.formant` block in `/root/.ssh/config` makes `ssh` use this underneath:

```bash
fctl port-forward <device-name> -r 127.0.0.1 -p %p
```

You can also test the port forward manually:

```bash
fctl port-forward <device-name> -r 127.0.0.1 -p 22
```

Note: if you mount `"$HOME/.ssh:/root/.ssh"` from the host, that mount can hide the `/root/.ssh/config` created inside the image. In that case, use the recommended method with `ssh -o ProxyCommand=...`.

And for local tunnels:

```bash
ssh -NT -L 8080:localhost:8080 <user>@<device-name>.formant
```

## Close for today

If you only want to leave the current container:

```bash
exit
```

You can also use `Ctrl+D`.

Because the container runs with `--rm`, when you exit:

- the container removes itself
- the `docker-fctl:jammy` image remains saved
- this folder remains intact

## Reopen another day

```bash
cd /home/gmr/git/docker-fctl
docker run --rm -it \
  -v "$HOME/.ssh:/root/.ssh" \
  docker-fctl:jammy
```

## Delete everything

If you want to delete only the Docker image:

```bash
docker rmi docker-fctl:jammy
```

If you also want to delete the working folder:

```bash
rm -rf /home/gmr/git/docker-fctl
```

# Connection to Merritt

```bash
ssh -o PreferredAuthentications=password \
    -o PubkeyAuthentication=no \
    -o ProxyCommand='fctl port-forward Merritt -r 127.0.0.1 -p 22' \
    gmruser@Merritt
```

# Bitwarden Password

Collections -> PC Logins -> Merritt
