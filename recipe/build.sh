#!/bin/bash

set -e

declare -a BUILD_FLAGS

if [[ $(uname) == Darwin ]]; then

  # Without this, wx tries to build a universal binary by default
  BUILD_FLAGS+=(--mac_arch="$OSX_ARCH")

elif [[ $(uname) == Linux ]]; then

  BUILD_FLAGS+=(--gtk3)
fi

BUILD_FLAGS+=(--verbose)
BUILD_FLAGS+=(--jobs=$CPU_COUNT)
BUILD_FLAGS+=(--prefix=$PREFIX)

# Build against existing wxwidgets installed in $PREFIX
BUILD_FLAGS+=(--no_magic)
BUILD_FLAGS+=(--use_syswx)
BUILD_FLAGS+=(--dump_waf_log)

export DOXYGEN=${BUILD_PREFIX}/bin/doxygen

${PYTHON} build_wxpy.py dox etg sip         "${BUILD_FLAGS[@]}"
${PYTHON} build_wxpy.py build_py install_py "${BUILD_FLAGS[@]}"
