From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Mon, 26 Mar 2018 18:42:54 +0000
Message-ID: <37316.c376270146@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-376270146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=4a6fdfa0-4dad-4af1-9157-ce65d18390cc)

Attempted: qutebrowser

Partial log (click to expand)
```
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [Makefile.ANGLE.DerivedSources:421: generated/glslang_tab.h] Illegal instruction: 4
make[2]: Leaving directory '/private/tmp/nix-build-qtwebkit-5.9.1.drv-0/qtwebkit-opensource-src-5.9.1/Source/ThirdParty/ANGLE'
make[1]: *** [Makefile.ANGLE:42: sub-DerivedSources-pri-make_first-ordered] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qtwebkit-5.9.1.drv-0/qtwebkit-opensource-src-5.9.1/Source/ThirdParty/ANGLE'
make: *** [Makefile:139: sub-Source-ThirdParty-ANGLE-ANGLE-pro-make_first-ordered] Error 2
builder for '/nix/store/w08s8b5cf3kvx3kh38wvdi13c9hfsnql-qtwebkit-5.9.1.drv' failed with exit code 2
cannot build derivation '/nix/store/xf4hnajr28n8m2wy8gk044p7z475ck1k-python3.6-PyQt-5.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/w83nh1c1imlip0r0ik5g8af8q905lpzd-qutebrowser-1.2.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/w83nh1c1imlip0r0ik5g8af8q905lpzd-qutebrowser-1.2.0.drv' failed
```
