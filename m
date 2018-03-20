From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Tue, 20 Mar 2018 21:25:39 +0000
Message-ID: <37316.c374762256@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-374762256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=f151f604-4654-4521-b967-d19df671cea2)

Attempted: qutebrowser

Partial log (click to expand)
```
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [Makefile.ANGLE.DerivedSources:421: generated/glslang_tab.h] Illegal instruction: 4
make[2]: Leaving directory '/private/tmp/nix-build-qtwebkit-5.9.1.drv-0/qtwebkit-opensource-src-5.9.1/Source/ThirdParty/ANGLE'
make[1]: *** [Makefile.ANGLE:42: sub-DerivedSources-pri-make_first-ordered] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qtwebkit-5.9.1.drv-0/qtwebkit-opensource-src-5.9.1/Source/ThirdParty/ANGLE'
make: *** [Makefile:139: sub-Source-ThirdParty-ANGLE-ANGLE-pro-make_first-ordered] Error 2
builder for '/nix/store/lx504v5zpkyx3zqa4w75pvbk2zfn25mq-qtwebkit-5.9.1.drv' failed with exit code 2
cannot build derivation '/nix/store/llnnqm3xk8zgicmr4m84h3yjgixxr7xd-python3.6-PyQt-5.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cgx24c03p30p1kwxsrvja9krafs6if5r-qutebrowser-1.2.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/cgx24c03p30p1kwxsrvja9krafs6if5r-qutebrowser-1.2.0.drv' failed
```
