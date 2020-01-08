From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trojita is broken on nixos-unstable
Date: Wed, 08 Jan 2020 07:11:13 +0000
Message-ID: <77296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77296
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trojita failts to build on nixos-unstable

**To Reproduce**
Steps to reproduce the behavior:
nix-build -A trojita

**Expected behavior**
Trojita should build

**Additional context**
```
[ 21%] Building CXX object CMakeFiles/UiUtils.dir/src/UiUtils/PlainTextFormatter.cpp.o
/nix/store/5nxyf0yn836j0acm82cz3g50d4glk5df-binutils-2.31.1/bin/ld: cannot find -lsecret-1
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/trojita_plugin_QtKeychainPasswordPlugin.dir/build.make:103: trojita_plugin_QtKeychainPasswordPlugin.so] Error 1
make[1]: *** [CMakeFiles/Makefile2:382: CMakeFiles/trojita_plugin_QtKeychainPasswordPlugin.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```

**Metadata**
https://github.com/NixOS/nixpkgs-channels/commit/9beb0d1ac2ebd6063efbdc4d3631f8ce137bbf90

Maintainer information:
cc @ehmry

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77296
