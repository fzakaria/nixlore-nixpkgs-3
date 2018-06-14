From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-linuxbrowser: 0.3.1 -> 0.4.0
Date: Thu, 14 Jun 2018 07:52:54 +0000
Message-ID: <41978.c397205025@nixpkgs.nixlore.dev>
In-Reply-To: <41978@nixpkgs.nixlore.dev>
References: <41978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41978#issuecomment-397205025
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41978&attempt_id=4cc4eecf-092d-42df-8363-16624b7f1a4a)

Attempted: obs-linuxbrowser

Partial log (click to expand)
```
g++: error: unrecognized command line option '-m64'
g++: error: unrecognized command line option '-m64'
make[3]: *** [libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/build.make:973: libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/views/menu_button_delegate_cpptoc.cc.o] Error 1
make[3]: *** [libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/build.make:921: libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/test/translator_test_scoped_client_child_cpptoc.cc.o] Error 1
make[2]: *** [CMakeFiles/Makefile2:86: libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:98: libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/rule] Error 2
make: *** [Makefile:118: libcef_dll_wrapper] Error 2
builder for '/nix/store/y4gg270r7hi2gajdfffpzm34d9aj4pbv-cef-binary-3.3325.1750.gaabe4c4.drv' failed with exit code 2
cannot build derivation '/nix/store/dwvql08ysf62kqkkr5wzipvs9pqvnyg4-obs-linuxbrowser-0.4.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/dwvql08ysf62kqkkr5wzipvs9pqvnyg4-obs-linuxbrowser-0.4.0.drv' failed
```
