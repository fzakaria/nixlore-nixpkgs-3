From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Thu, 15 Nov 2018 19:43:03 +0000
Message-ID: <49721.c439165742@nixpkgs.nixlore.dev>
In-Reply-To: <49721@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#issuecomment-439165742
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49721&attempt_id=6c806c89-a67f-4e47-b471-df209b88b3c0)

Attempted: python27Packages.jupyter, python27Packages.jupyter_console

Partial log (click to expand)
```
make[1]: *** [CMakeFiles/Makefile2:2325: Source/WebKit2/CMakeFiles/WebKit2.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 83%] Linking CXX static library ../../lib/libWebCoreTestSupport.a
[ 83%] Built target WebCoreTestSupport
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/m00h6571r6ng5vg7hb0s0r2h361wqx6b-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 2
cannot build derivation '/nix/store/0qf7z12dqhmizn2qn6vfdzqxm76w8wr9-python2.7-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cjqip8zb46vq44lkvif2vy5aw0dgh1lb-python2.7-qtconsole-4.4.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5m82sa7ix3wp009qclw0gjfrcdpq5n3h-python2.7-jupyter-1.0.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/5m82sa7ix3wp009qclw0gjfrcdpq5n3h-python2.7-jupyter-1.0.0.drv', '/nix/store/sh1qxp5i17inm1r3chdszmahh8axvpzv-python2.7-jupyter_console-5.2.0.drv' failed
```
