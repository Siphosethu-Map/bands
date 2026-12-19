#!/bin/bash
set -e

APP_DIR=/home/ec2-user/app
PY=/home/ec2-user/venv/bin/python

# Files arrive owned by root; hand them to ec2-user
chown -R ec2-user:ec2-user "$APP_DIR"

# Run the app's setup steps as ec2-user, with the production environment loaded
sudo -u ec2-user bash -c "
  set -e
  cd $APP_DIR
  set -a
  source /home/ec2-user/bandvault.env
  set +a
  $PY -m pip install -r requirements.txt
  $PY manage.py migrate --noinput
  $PY manage.py collectstatic --noinput
"