##----------------------------------------------------------------------------##
##                                                                            ##
## MIRV Compiler                                                              ##
##                                                                            ##
##----------------------------------------------------------------------------##
##
## Copyright 2025 David A. Greene
##
##----------------------------------------------------------------------------##
##
## This file is part of the MIRV compiler.
##
## The MIRV compiler is free software: you can redistribute it and/or modify it
## under the terms of the GNU Affero General Public License as published by the
## Free Software Foundation, either version 3 of the License, or (at your
## option) any later version.
##
## The MIRV compiler is distributed in the hope that it will be useful, but
## WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
## FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more
## details.
##
## You should have received a copy of the GNU Affero General Public License
## along with the MIRV compiler. If not, see <https://www.gnu.org/licenses/>.
##
##----------------------------------------------------------------------------##

# Glue buildfile that "pulls" all the packages in the project.
#

branch = $process.run(git rev-parse --abbrev-ref HEAD)

pkg_dirs = $regex.split(                                                       \
    $process.run(                                                              \
        awk '/location:/ { printf "%s ", $2 }' packages.manifest               \
    ),                                                                         \
    '(\S+)',                                                                   \
    '\1',                                                                      \
    format_no_copy                                                             \
)

import pkgs = libcpptest/ # $pkg_dirs

./: $pkgs

define do: alias

################################################################################
## Configure rules
################################################################################

do{config-clang-debug}:
{{
    diag configure do{config-clang-debug}

    buildroot = ../build-mirv-project-$branch-clang-debug

    if! $filesystem.directory_exists($buildroot)
        bdep init -C $buildroot @$branch-clang-debug cc \
             config.config.load=./build-config/clang.debug.build
    end
}}

do{config-clang-release}:
{{
    diag configure do{config-clang-release}

    buildroot = ../build-mirv-project-$branch-clang-release

    if! $filesystem.directory_exists($buildroot)
        bdep init -C $buildroot @$branch-clang-release cc \
             config.config.load=./build-config/clang.release.build
    end
}}

do{config-gcc-debug}:
{{
    diag configure do{config-gcc-debug}

    buildroot = ../build-mirv-project-$branch-gcc-debug

    if! $filesystem.directory_exists($buildroot)
        bdep init -C $buildroot @$branch-gcc-debug cc \
             config.config.load=./build-config/gcc.debug.build
    end
}}

do{config-gcc-release}:
{{
    diag configure do{config-gcc-release}

    buildroot = ../build-mirv-project-$branch-gcc-release

    if! $filesystem.directory_exists($buildroot)
        bdep init -C $buildroot @$branch-gcc-release cc \
             config.config.load=./build-config/gcc.release.build
    end
}}

do{config-all}: do{config-clang-debug} do{config-clang-release} \
                do{config-gcc-debug} do{config-gcc-release}
{{
}}

################################################################################
## Build rules
################################################################################

do{build-clang-debug}:
{{
    diag build do{build-clang-debug}
    buildroot = ../build-mirv-project-$branch-clang-debug
    b $buildroot/
}}

do{build-clang-release}:
{{
    diag build do{build-clang-release}
    buildroot = ../build-mirv-project-$branch-clang-release
    b $buildroot/
}}

do{build-gcc-debug}:
{{
    diag build do{build-gcc-debug}
    buildroot = ../build-mirv-project-$branch-gcc-debug
    b $buildroot/
}}

do{build-gcc-release}:
{{
    diag build do{build-gcc-release}
    buildroot = ../build-mirv-project-$branch-gcc-release
    b $buildroot/
}}

do{build-all}: do{build-clang-debug} do{build-clang-release} \
               do{build-gcc-debug} do{build-gcc-release}
{{
}}
