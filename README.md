# Glances

Glances is an open-source system cross-platform monitoring tool. It allows real-time monitoring of various aspects of your system such as CPU, memory, disk, network usage etc. It also allows monitoring of running processes, logged in users, temperatures, voltages, fan speeds etc. It also supports container monitoring, it supports different container management systems such as Docker, LXC. The information is presented in an easy to read dashboard and can also be used for remote monitoring of systems via a web interface or command line interface. It is easy to install and use and can be customized to show only the information that you are interested in.

nicolargo.github.io/glances

<img src="https://camo.githubusercontent.com/145005a4164ee40ededc1a1090445a41a1e25d823547e7ecedcd5486a86931ae/68747470733a2f2f6e69636f6c6172676f2e6769746875622e696f2f676c616e6365732f7075626c69632f696d616765732f676c616e6365732e706e67" width="30%" height="auto" alt="Glances logo">

## How to use this Makejail

### CLI

```console
$ appjail oci run \
    -o ephemeral \
    -o overwrite=force \
    -o virtualnet=":<random> default" \
    -o nat \
    ghcr.io/appjail-makejails/glances glances &&
  appjail stop glances
```

### Web-UI

```console
$ appjail oci run -Pd \
    -o overwrite=force \
    -o virtualnet=":<random> default" \
    -o nat \
    -o expose=61208 \
    ghcr.io/appjail-makejails/glances glances -w
```

### Arguments (stage: build)

* `glances_from` (default: `ghcr.io/appjail-makejails/glances`): Location of OCI image. See also [OCI Configuration](#oci-configuration).
* `glances_tag` (default: `latest`): OCI image tag. See also [OCI Configuration](#oci-configuration).

### Environment (OCI image)

* `PGID` (default: `1000`): Equivalent to `PUID` but for the Process Group ID.
* `PUID` (default: `1000`): Process User ID for the container's main process, allowing you to match the owner of files written to mounted host volumes to your host system's user. Writable volumes are changed based on this environment variable.
* `UMASK` (default: `0022`): Override default umask setting.

## OCI Configuration

```yaml
build:
  variants:
    - tag: 15.1
      containerfile: Containerfile
      aliases: ["latest"]
      default: true
      args:
        FREEBSD_RELEASE: "15.1"
        PYVER: "312"
        NO_PKGCLEAN: "1"
      cache_dirs: ["pkgcache0:/var/cache/pkg"]
```
