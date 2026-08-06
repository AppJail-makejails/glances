#!/bin/sh

. /lib.subr

set -e

create_user

change_owner /app

if [ "${1#-}" != "$1" ]; then
    set -- glances "$@"
fi

if [ "$1" = "glances" ]; then
    set -- su-exec noroot "$@"
fi

exec "$@"
