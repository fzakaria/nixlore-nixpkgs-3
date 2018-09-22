From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: Add version and meta to `buildEnv` package
Date: Sat, 22 Sep 2018 12:10:32 +0000
Message-ID: <47164.c423739812@nixpkgs.nixlore.dev>
In-Reply-To: <47164@nixpkgs.nixlore.dev>
References: <47164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47164#issuecomment-423739812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47164&attempt_id=101bf205-dbe7-4140-9aa6-030e451abfba)

Attempted: weechat

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1c3drc6cfx3w0xa4hai4ii3gnyb8fhf2-weechat-2.2-python/lib
patching script interpreter paths in /nix/store/1c3drc6cfx3w0xa4hai4ii3gnyb8fhf2-weechat-2.2-python
checking for references to /build in /nix/store/1c3drc6cfx3w0xa4hai4ii3gnyb8fhf2-weechat-2.2-python...
building '/nix/store/qbw49k6igzpsydnqffayybq2pjsi1wdz-weechat-plugins.drv'...
building '/nix/store/xs6rzb3q2d1gs04nfs5z5wwk0p185x6y-weechat-headless.drv'...
building '/nix/store/sqk93cr4z3b5wsq2f1yh2raxyq7dm8j2-weechat.drv'...
building '/nix/store/r3x6i7vvk9cs76plgs3wdr6aj5y36q9m-weechat-bin-env-2.2.drv'...
created 2 symlinks in user environment
/nix/store/0x4rc2jliykv076m0sddvsg6lilkk6z2-weechat-bin-env-2.2
```
