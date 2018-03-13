From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.1.1 -> 1.2.0
Date: Tue, 13 Mar 2018 17:42:30 +0000
Message-ID: <36916.c372754970@nixpkgs.nixlore.dev>
In-Reply-To: <36916@nixpkgs.nixlore.dev>
References: <36916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36916#issuecomment-372754970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36916&attempt_id=c46a7b4c-7658-4584-9047-c3384600a05a)

Attempted: qutebrowser

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-qtlocation-5.10.1.drv-0/qtlocation-everywhere-src-5.10.1/src/plugins'
make[1]: *** [Makefile:205: sub-plugins-make_first] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-qtlocation-5.10.1.drv-0/qtlocation-everywhere-src-5.10.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for '/nix/store/mbrmvndb131zhsc2s3b3dax28jsjlp2d-qtlocation-5.10.1.drv' failed with exit code 2
cannot build derivation '/nix/store/arg85ijpa0sl0kmv9gjf4i2kby2sixzr-qtwebengine-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/77rlhwwpg5jplkdm5x12k309a1rr9sza-qtwebkit-5.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mnfx7xhw3zash9n01apbdjwcb47qswrj-python3.6-PyQt-5.10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/grhvxrrvm68770q4cyhab9cdlxvg1s32-qutebrowser-1.2.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/grhvxrrvm68770q4cyhab9cdlxvg1s32-qutebrowser-1.2.0.drv' failed
```
