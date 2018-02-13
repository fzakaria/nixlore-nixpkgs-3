From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libxkbcommon:_0.7.2_=E2=86=92_0.8.0?=
Date: Tue, 13 Feb 2018 18:19:04 +0000
Message-ID: <34429.c365356288@nixpkgs.nixlore.dev>
In-Reply-To: <34429@nixpkgs.nixlore.dev>
References: <34429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34429#issuecomment-365356288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34429&attempt_id=312e2ab9-2030-4702-92d8-9b07bd4005ef)

Partial log (click to expand)
```
[32/94] Compiling C object 'xkbcommon-internal@sta/src_utf8.c.o'.
[33/94] Linking static target libxkbcommon-internal.a.
[34/94] Linking target libxkbcommon.0.dylib.
FAILED: libxkbcommon.0.dylib
clang  -o libxkbcommon.0.dylib  -Wl,-headerpad_max_install_names -shared -install_name @rpath/libxkbcommon.0.dylib -Wl,-force_load libxkbcommon-internal.a -Wl,--version-script=/private/tmp/nix-build-libxkbcommon-0.8.0.drv-0/libxkbcommon-0.8.0/xkbcommon.map
ld: unknown option: --version-script=/private/tmp/nix-build-libxkbcommon-0.8.0.drv-0/libxkbcommon-0.8.0/xkbcommon.map
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.
builder for '/nix/store/n4jwn13fksg6z945waxslmmxsihf49yz-libxkbcommon-0.8.0.drv' failed with exit code 1
error: build of '/nix/store/n4jwn13fksg6z945waxslmmxsihf49yz-libxkbcommon-0.8.0.drv' failed
```
