#!/bin/sh
set -eu
script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
. "$script_dir/profile-lib.sh"
validate_profile_env
project_dir=$(dirname "$script_dir")
case "${1:-https}" in
    http) template="$project_dir/nginx/no_ssl.conf.template";;
    https) template="$project_dir/nginx/main.conf.template";;
    *) fail 'Использование: render-nginx.sh [http|https]';;
esac
# Do not expand nginx variables such as $host or $request_uri.
envsubst '$DOMAIN $NETWORK_PATH $NETWORK_PORT' < "$template"
