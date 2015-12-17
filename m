From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rtags does not build on El Capitan
Date: Thu, 17 Dec 2015 16:27:19 +0000
Message-ID: <11789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11789
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
remote: Total 32489 (delta 53), reused 0 (delta 0), pack-reused 32380
Receiving objects: 100% (32489/32489), 20.02 MiB | 2.01 MiB/s, done.
Resolving deltas: 100% (19616/19616), done.
From https://github.com/andersbakken/rtags
 * [new branch]      child-diagnostics -> origin/child-diagnostics
 * [new branch]      debugging_403 -> origin/debugging_403
 * [new branch]      develop    -> origin/develop
 * [new branch]      expanded-symbols -> origin/expanded-symbols
 * [new branch]      instancelocation -> origin/instancelocation
 * [new branch]      issue445   -> origin/issue445
 * [new branch]      master     -> origin/master
 * [new branch]      pch        -> origin/pch
 * [new branch]      templatework -> origin/templatework
 * [new branch]      wip423     -> origin/wip423
 * [new branch]      wipelisp   -> origin/wipelisp
 * [new tag]         1.0rc      -> 1.0rc
 * [new tag]         v1.0       -> v1.0
 * [new tag]         v1.1       -> v1.1
 * [new tag]         v1.2       -> v1.2
 * [new tag]         v2.0       -> v2.0
Switched to a new branch 'fetchgit'
Submodule 'src/rct' (https://github.com/Andersbakken/rct) registered for path 'src/rct'
Initialized empty Git repository in /nix/store/24bli86mda2w0kjgxbczkyq1a99kddmq-rtags-9fed420/src/rct/.git/
remote: Counting objects: 4847, done.
remote: Compressing objects: 100% (8/8), done.
remote: Total 4847 (delta 2), reused 0 (delta 0), pack-reused 4839
Receiving objects: 100% (4847/4847), 1.34 MiB | 804.00 KiB/s, done.
Resolving deltas: 100% (3403/3403), done.
From https://github.com/Andersbakken/rct
 * [new branch]      adamwg-checksum-file -> origin/adamwg-checksum-file
 * [new branch]      btree      -> origin/btree
 * [new branch]      compress   -> origin/compress
 * [new branch]      connection_versioning -> origin/connection_versioning
 * [new branch]      cygwin     -> origin/cygwin
 * [new branch]      cygwin2    -> origin/cygwin2
 * [new branch]      db         -> origin/db
 * [new branch]      delayedconnection -> origin/delayedconnection
 * [new branch]      encode-wip -> origin/encode-wip
 * [new branch]      eventlogging -> origin/eventlogging
 * [new branch]      eventloop  -> origin/eventloop
 * [new branch]      flymake-replacement -> origin/flymake-replacement
 * [new branch]      fspollwork -> origin/fspollwork
 * [new branch]      header-cleanup -> origin/header-cleanup
 * [new branch]      kqueue     -> origin/kqueue
 * [new branch]      master     -> origin/master
 * [new branch]      master_no_rx -> origin/master_no_rx
 * [new branch]      move       -> origin/move
 * [new branch]      poll       -> origin/poll
 * [new branch]      scriptengine -> origin/scriptengine
 * [new branch]      serializer-shmem -> origin/serializer-shmem
 * [new branch]      threadpool -> origin/threadpool
 * [new branch]      udp        -> origin/udp
 * [new branch]      waitforfinished -> origin/waitforfinished
Switched to a new branch 'fetchgit'
git revision is 9fed420d20935faf55770765591fc2de02eeee28
git human-readable version is v2.0-637-g9fed420
Commit date is 2015-10-14 15:18:53 -0700
removing `.git'...
building path(s) ‘/nix/store/cyjrqf9zhvdxvfja3k6mc22pnvw72vfz-rtags-9fed420’
unpacking sources
unpacking source archive /nix/store/24bli86mda2w0kjgxbczkyq1a99kddmq-rtags-9fed420
source root is rtags-9fed420
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_NAME_DIR=/nix/store/cyjrqf9zhvdxvfja3k6mc22pnvw72vfz-rtags-9fed420/lib -DCMAKE_INSTALL_PREFIX=/nix/store/cyjrqf9zhvdxvfja3k6mc22pnvw72vfz-rtags-9fed420
-- The C compiler identification is Clang 3.6.2
-- The CXX compiler identification is Clang 3.6.2
-- Check for working C compiler: /nix/store/2bf6xr0v5mxlfx0lawgk6lcnw5dibk1a-clang-wrapper-3.6.2/bin/clang
-- Check for working C compiler: /nix/store/2bf6xr0v5mxlfx0lawgk6lcnw5dibk1a-clang-wrapper-3.6.2/bin/clang -- works
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working CXX compiler: /nix/store/2bf6xr0v5mxlfx0lawgk6lcnw5dibk1a-clang-wrapper-3.6.2/bin/clang++
-- Check for working CXX compiler: /nix/store/2bf6xr0v5mxlfx0lawgk6lcnw5dibk1a-clang-wrapper-3.6.2/bin/clang++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- llvm-config executable found: /nix/store/gzh2zias4nnybkkia0rhjh6gsabl8ll8-llvm-config
-- Using Clang version 3.6.2 from /nix/store/6dvqqlsciy1fgsp8636g4c18080i5mh0-llvm-3.6.2/lib with CXXFLAGS -I/nix/store/6dvqqlsciy1fgsp8636g4c18080i5mh0-llvm-3.6.2/include -stdlib=libc++ -fPIC -fvisibility-inlines-hidden -Wall -W -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wmissing-field-initializers -pedantic -Wno-long-long -Wcovered-switch-default -Wnon-virtual-dtor    -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -isystem /nix/store/7j0xlh1xanhfihsx8kmmwxhdapih87a4-clang-3.6.2/include
-- Found LibClang: /nix/store/7j0xlh1xanhfihsx8kmmwxhdapih87a4-clang-3.6.2/lib/libclang.dylib
-- Found Curses: /usr/lib/libcurses.dylib
-- Looking for backtrace
-- Looking for backtrace - found
-- Looking for CLOCK_MONOTONIC_RAW
-- Looking for CLOCK_MONOTONIC_RAW - not found
-- Looking for CLOCK_MONOTONIC
-- Looking for CLOCK_MONOTONIC - not found
-- Looking for mach_absolute_time
-- Looking for mach_absolute_time - found
-- Looking for inotify_init
-- Looking for inotify_init - not found
-- Looking for kqueue
-- Looking for kqueue - found
-- Looking for epoll_wait
-- Looking for epoll_wait - not found
-- Looking for select
-- Looking for select - found
-- Looking for FD_CLOEXEC
-- Looking for FD_CLOEXEC - found
-- Looking for SO_NOSIGPIPE
-- Looking for SO_NOSIGPIPE - found
-- Looking for MSG_NOSIGNAL
-- Looking for MSG_NOSIGNAL - not found
-- Looking for GetLogicalProcessorInformation
-- Looking for GetLogicalProcessorInformation - not found
-- Looking for SCHED_IDLE
-- Looking for SCHED_IDLE - not found
-- Looking for SHM_DEST
-- Looking for SHM_DEST - not found
OS X version /bin/sh: sw_vers: command not found
-- Using kqueue
-- Performing Test HAVE_STATMTIM
-- Performing Test HAVE_STATMTIM - Failed
-- Found ZLIB: /nix/store/5i2p5jbj5mdn7n6axd6n59zkgg2inzlw-zlib-1.2.8/lib/libz.dylib (found version "1.2.8")
-- Found OpenSSL: /nix/store/nhpry0z95nkw1kk8j1dlwkrpm150xxgz-openssl-1.0.1p/lib/libssl.dylib;/nix/store/nhpry0z95nkw1kk8j1dlwkrpm150xxgz-openssl-1.0.1p/lib/libcrypto.dylib (found version "1.0.1p")
-- Performing Test HAVE_CXX11
-- Performing Test HAVE_CXX11 - Success
-- Performing Test HAVE_UNORDERDED_MAP_WORKING_MOVE_CONSTRUCTOR
-- Performing Test HAVE_UNORDERDED_MAP_WORKING_MOVE_CONSTRUCTOR - Success
Copying files from /private/var/folders/g5/vwqh3f854dz660v7zzn0s0680000gn/T/nix-build-rtags-9fed420.drv-0/rtags-9fed420/bin to /private/var/folders/g5/vwqh3f854dz660v7zzn0s0680000gn/T/nix-build-rtags-9fed420.drv-0/rtags-9fed420/build/bin
-- Bash completion file will not be installed, as cmake bash-completion package was not found!
--
-- The following OPTIONAL packages have been found:

 * ZLIB
 * OpenSSL

-- The following REQUIRED packages have been found:

 * LibClang
 * Curses

-- Configuring done
-- Generating done
-- Build files have been written to: /private/var/folders/g5/vwqh3f854dz660v7zzn0s0680000gn/T/nix-build-rtags-9fed420.drv-0/rtags-9fed420/build
building
make flags: SHELL=/nix/store/pn9r6i3d1b67m9kh1yrqs0wycx684c68-bash-4.3-p42/bin/bash
Scanning dependencies of target rct
[  1%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/AES256CBC.cpp.o
[  2%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/SHA256.cpp.o
[  4%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Buffer.cpp.o
[  5%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Config.cpp.o
[  7%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Connection.cpp.o
[  8%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/CpuUsage.cpp.o
[ 10%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Date.cpp.o
[ 11%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/EventLoop.cpp.o
[ 12%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/FileSystemWatcher.cpp.o
[ 14%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Log.cpp.o
[ 15%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/MemoryMonitor.cpp.o
[ 17%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Message.cpp.o
[ 18%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/MessageQueue.cpp.o
[ 20%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Path.cpp.o
[ 21%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Plugin.cpp.o
[ 22%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Process.cpp.o
[ 24%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Rct.cpp.o
[ 25%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/ReadWriteLock.cpp.o
[ 27%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Semaphore.cpp.o
[ 28%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/SharedMemory.cpp.o
[ 30%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/SocketClient.cpp.o
[ 31%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/SocketServer.cpp.o
[ 32%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/String.cpp.o
[ 34%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Thread.cpp.o
[ 35%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/ThreadPool.cpp.o
[ 37%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Timer.cpp.o
[ 38%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/Value.cpp.o
[ 40%] Building C object src/rct/CMakeFiles/rct.dir/cJSON/cJSON.c.o
[ 41%] Building CXX object src/rct/CMakeFiles/rct.dir/rct/FileSystemWatcher_kqueue.cpp.o
[ 42%] Linking CXX static library librct.a
[ 42%] Built target rct
Scanning dependencies of target rtags
[ 44%] Building CXX object src/CMakeFiles/rtags.dir/IndexMessage.cpp.o
[ 45%] Building CXX object src/CMakeFiles/rtags.dir/Location.cpp.o
[ 47%] Building CXX object src/CMakeFiles/rtags.dir/Symbol.cpp.o
[ 48%] Building CXX object src/CMakeFiles/rtags.dir/QueryMessage.cpp.o
[ 50%] Building CXX object src/CMakeFiles/rtags.dir/RTags.cpp.o
[ 51%] Linking CXX static library librtags.a
[ 51%] Built target rtags
Scanning dependencies of target rc
[ 52%] Building CXX object src/CMakeFiles/rc.dir/rc.cpp.o
[ 54%] Building CXX object src/CMakeFiles/rc.dir/RClient.cpp.o
[ 55%] Linking CXX executable ../bin/rc
ld: framework not found CoreServices
clang-3.6: error: linker command failed with exit code 1 (use -v to see invocation)
src/CMakeFiles/rc.dir/build.make:124: recipe for target 'bin/rc' failed
make[2]: *** [bin/rc] Error 1
CMakeFiles/Makefile2:190: recipe for target 'src/CMakeFiles/rc.dir/all' failed
make[1]: *** [src/CMakeFiles/rc.dir/all] Error 2
Makefile:127: recipe for target 'all' failed
make: *** [all] Error 2
builder for ‘/nix/store/c3px87hb146cdzgfixqjihkxhvrcai75-rtags-9fed420.drv’ failed with exit code 2
error: build of ‘/nix/store/c3px87hb146cdzgfixqjihkxhvrcai75-rtags-9fed420.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11789
