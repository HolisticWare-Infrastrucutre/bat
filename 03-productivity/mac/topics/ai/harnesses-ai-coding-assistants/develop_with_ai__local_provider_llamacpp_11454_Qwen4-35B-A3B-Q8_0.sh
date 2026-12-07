#!/bin/bash

export MODEL_NAME="Qwen4-35B-A3B-Q8_0"
export PORT=11454

export DIR_CURRENT=$(pwd)

ttab \
    -w \
    -d $DIR_CURRENT \
    "\
    source $HOME/bat/03-productivity/mac/topics/ai/hosts-providers-backends/llama.cpp/serve-$MODEL_NAME.sh \
    "

ttab \
    -d $DIR_CURRENT \
    "\
    export ANTHROPIC_API_KEY=''; \
    export ANTHROPIC_BASE_URL=http://localhost:$PORT; \
    export ANTHROPIC_MODEL=$MODEL_NAME; \
    claude --model $MODEL_NAME \
    "

ttab \
    -d $DIR_CURRENT \
    "\
    export COPILOT_OFFLINE=true; \
    export COPILOT_PROVIDER_API_KEY= ; \
    export COPILOT_PROVIDER_BASE_URL=http://localhost:$PORT ; \
    export COPILOT_MODEL=$MODEL_NAME; copilot \
    "

# ttab \
#     -d $DIR_CURRENT \
#     "\
#     export OPENAI_API_KEY='' ; \
#     export ANTHROPIC_API_KEY=''; \
#     opencode
#     "

ttab \
    -d $DIR_CURRENT \
    "\
    hermes;
    "

ttab \
    -d $DIR_CURRENT \
    "\
    echo harnesses to the right have no plan mode \
    "

ttab \
    -d $DIR_CURRENT \
    "\
    export LLAMA_BASE_URL=http://127.0.0.1:$PORT ; \
    export LLAMA_API_KEY=optional-secret ; \
    pi \
    "

ttab \
    -d $DIR_CURRENT \
    crush

ttab \
    -d $DIR_CURRENT \
    "export SMALLCODE_MODEL=$MODEL_NAME; export SMALLCODE_BASE_URL=http://localhost:$PORT/v1; smallcode"
