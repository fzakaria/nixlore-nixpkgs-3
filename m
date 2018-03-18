From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Sun, 18 Mar 2018 14:12:53 +0000
Message-ID: <37316.c374002398@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-374002398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=435d95ba-1c51-4c47-b20d-fead25edd6cb)

Attempted: qutebrowser

Partial log (click to expand)
```
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [Makefile.ANGLE.DerivedSources:428: generated/ExpressionParser_tab.h] Illegal instruction: 4
make[2]: Leaving directory '/private/tmp/nix-build-qtwebkit-5.9.1.drv-0/qtwebkit-opensource-src-5.9.1/Source/ThirdParty/ANGLE'
make[1]: *** [Makefile.ANGLE:42: sub-DerivedSources-pri-make_first-ordered] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qtwebkit-5.9.1.drv-0/qtwebkit-opensource-src-5.9.1/Source/ThirdParty/ANGLE'
make: *** [Makefile:139: sub-Source-ThirdParty-ANGLE-ANGLE-pro-make_first-ordered] Error 2
builder for '/nix/store/wkcb7jjhkc1r5r2283rcxjy3viq09awl-qtwebkit-5.9.1.drv' failed with exit code 2
cannot build derivation '/nix/store/b76r57wxpx9yvncnqq5am74yipr7ragw-python3.6-PyQt-5.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/486rysrnlms7blkz2786p8wwrimyvmwn-qutebrowser-1.2.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/486rysrnlms7blkz2786p8wwrimyvmwn-qutebrowser-1.2.0.drv' failed
```
