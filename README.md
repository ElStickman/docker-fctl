# docker-fctl

Prueba aislada para intentar instalar el flujo historico de `fctl` dentro de un contenedor Ubuntu 22.04 (`jammy`).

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

## Verify inside the container

```bash
which fctl
fctl --help
cat /root/.ssh/config
```

## Close for today

Si solo quieres salir del contenedor actual:

```bash
exit
```

Tambien puedes usar `Ctrl+D`.

Como el contenedor corre con `--rm`, al salir:
- el contenedor se elimina solo
- la imagen `docker-fctl:jammy` queda guardada
- esta carpeta queda intacta

## Reopen another day

```bash
cd /home/gmr/git/docker-fctl
docker run --rm -it \
  -v "$HOME/.ssh:/root/.ssh" \
  docker-fctl:jammy
```

## Delete everything

Si quieres borrar solo la imagen Docker:

```bash
docker rmi docker-fctl:jammy
```

Si quieres borrar tambien la carpeta de trabajo:

```bash
rm -rf /home/gmr/git/docker-fctl
```
