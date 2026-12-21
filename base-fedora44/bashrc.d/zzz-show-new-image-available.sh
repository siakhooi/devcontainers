#!/bin/bash

readonly new_devcontainer="siakhooi/devcontainer:base-fedora45"
readonly expire_date='Jun 2027'

echo.info -n "
A new devcontainer image is available: "
echo.cyan "$new_devcontainer
"
echo.info -n "The current image will be available until: "
echo.cyan "$expire_date
"
