From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [19.09] weechat: 2.6 -> 2.7.1
Date: Thu, 20 Feb 2020 22:28:32 +0000
Message-ID: <80675.c589383434@nixpkgs.nixlore.dev>
In-Reply-To: <80675@nixpkgs.nixlore.dev>
References: <80675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80675#issuecomment-589383434
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

````
-- Looking for scm_install_gmp_memory_functions - found
-- Could NOT find V8 (missing:  V8_LIBRARY V8_INCLUDE_DIR)
CMake Error at src/plugins/CMakeLists.txt:152 (message):
  V8 (javascript) not found


-- Checking for one of the modules 'php7'
CMake Warning at cmake/FindPHP.cmake:59 (message):
  Could not find libphp7.  Ensure PHP >=7.0.0 development libraries are
  installed and compiled with `--enable-embed`.  Ensure `php-config` is in
  `PATH`.  You may set `-DCMAKE_LIBRARY_PATH=...` to the directory containing
  libphp7.
Call Stack (most recent call first):
  src/plugins/CMakeLists.txt:157 (find_package)


CMake Error at src/plugins/CMakeLists.txt:161 (message):
  Php not found


-- Looking for aspell_version_string
-- Looking for aspell_version_string - not found
-- Checking for one of the modules 'ncursesw'
-- Looking for include file ncursesw/ncurses.h
-- Looking for include file ncursesw/ncurses.h - found
-- Configuring incomplete, errors occurred!
See also "/build/weechat-2.7.1/build/CMakeFiles/CMakeOutput.log".
See also "/build/weechat-2.7.1/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/qp1xbcb1ahl9b4nxc2s8wmx4km79zj74-weechat-2.7.1.drv' failed with exit code 1
cannot build derivation '/nix/store/48bl7svi4alqz9jkfmpjh13mvmqrms1v-weechat-bin-env-2.7.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/48bl7svi4alqz9jkfmpjh13mvmqrms1v-weechat-bin-env-2.7.1.drv' failed
````
It fails to compile :/
