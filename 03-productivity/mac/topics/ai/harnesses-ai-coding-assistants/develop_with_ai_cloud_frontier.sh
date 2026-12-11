#!/bin/bash

export MODEL_NAME="Cloud Frontier Default"
export DIR_CURRENT=$(pwd)
export DIR_CURRENT=$(pwd)

ttab \
    -w \
    -d $DIR_CURRENT \
    "\
    figlet $MODEL_NAME; \
    echo $DIR_CURRENT \
    "

ttab \
    -d $DIR_CURRENT \
    "\
    claude \
    "

ttab \
    -d $DIR_CURRENT \
    "\
    copilot \
    "

ttab \
    -d $DIR_CURRENT \
    "\
    dev_api_keys_set_ai ; \
    codex \
    "

ttab \
    -d $DIR_CURRENT \
    "\
    $HOME/bat.private/mac/development/api-keys/ai/google/gemini/set.sh ; \
    gemini \
    "

ttab \
    -d $DIR_CURRENT \
    "\
    qwen \
    "
