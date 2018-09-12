From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] broken darwin packages (a)
Date: Wed, 12 Sep 2018 21:44:33 +0000
Message-ID: <46584.c420808365@nixpkgs.nixlore.dev>
In-Reply-To: <46584@nixpkgs.nixlore.dev>
References: <46584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46584#issuecomment-420808365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46584&attempt_id=16077d63-654d-4491-b192-ea363ee43031)

Attempted: alock, asio, asymptote, atlas, aws-okta, bitcoin-xt, ethsign

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/saajw4hm8gm7p58l9ydfa1bzi2ixndjf-ethsign-0.8.2-bin
shrinking /nix/store/saajw4hm8gm7p58l9ydfa1bzi2ixndjf-ethsign-0.8.2-bin/bin/ethsign
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/saajw4hm8gm7p58l9ydfa1bzi2ixndjf-ethsign-0.8.2-bin/bin
patching script interpreter paths in /nix/store/saajw4hm8gm7p58l9ydfa1bzi2ixndjf-ethsign-0.8.2-bin
checking for references to /build in /nix/store/saajw4hm8gm7p58l9ydfa1bzi2ixndjf-ethsign-0.8.2-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
error: build of '/nix/store/cikyqczmwfpn9jj8bnihwgssf2mnp4hv-atlas-3.10.3.drv', '/nix/store/phc970y0flc5anpbzsjbic9bszwypxgi-asymptote-2.47.drv' failed
```
