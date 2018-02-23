From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlc: 2.2.8 -> 3.0.2
Date: Fri, 23 Feb 2018 04:46:56 +0000
Message-ID: <35124.c367908637@nixpkgs.nixlore.dev>
In-Reply-To: <35124@nixpkgs.nixlore.dev>
References: <35124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35124#issuecomment-367908637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35124&attempt_id=f86a96ff-0f4e-4f5d-8634-1e9f509f4680)

Partial log (click to expand)
```
/nix/store/cb3slv3szhp46xkrczqw7mscy5mnk64l-coreutils-8.29/bin/install: cannot stat './vlc.appdata.xml': No such file or directory
make[3]: *** [Makefile:1345: install-appdataDATA] Error 1
make[3]: Leaving directory '/tmp/nix-build-vlc-3.0.0.drv-0/vlc-3.0.0/share'
make[2]: *** [Makefile:1678: install-am] Error 2
make[2]: Leaving directory '/tmp/nix-build-vlc-3.0.0.drv-0/vlc-3.0.0/share'
make[1]: *** [Makefile:1530: install-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-vlc-3.0.0.drv-0/vlc-3.0.0'
make: *** [Makefile:1996: install] Error 2
builder for ‘/nix/store/mi6hkmjkkz7xhyj4di6yrl762q49dj54-vlc-3.0.0.drv’ failed with exit code 2
error: build of ‘/nix/store/mi6hkmjkkz7xhyj4di6yrl762q49dj54-vlc-3.0.0.drv’ failed
```
