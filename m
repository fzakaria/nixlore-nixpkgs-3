From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 16:42:43 +0000
Message-ID: <47426.c425161982@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425161982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47426&attempt_id=3c0b5099-036a-4b75-a00e-cd755fa38c97)

Attempted: texlive.combined.scheme-context

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/sfgxgpz1h0fpz47ah2h2rppw0givzjl2-texlive-core-big.bin-2018-metapost/bin
patching script interpreter paths in /nix/store/sfgxgpz1h0fpz47ah2h2rppw0givzjl2-texlive-core-big.bin-2018-metapost
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9mrngj0mhlsm7pdh6r8l0mpx44lbaa4d-texlive-core-big.bin-2018-luatex/bin
patching script interpreter paths in /nix/store/9mrngj0mhlsm7pdh6r8l0mpx44lbaa4d-texlive-core-big.bin-2018-luatex
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7yihsyhd3s896m7ndh82dzwmwbras3mf-texlive-core-big.bin-2018-xetex/bin
patching script interpreter paths in /nix/store/7yihsyhd3s896m7ndh82dzwmwbras3mf-texlive-core-big.bin-2018-xetex
cannot build derivation '/nix/store/079v92krmvlbz9wlqpaxsl1swdww4rss-texlive-combined-context-2018.drv': 5 dependencies couldn't be built
error: build of '/nix/store/079v92krmvlbz9wlqpaxsl1swdww4rss-texlive-combined-context-2018.drv' failed
```
