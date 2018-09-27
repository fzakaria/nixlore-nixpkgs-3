From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 16:40:21 +0000
Message-ID: <47426.c425161246@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425161246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47426&attempt_id=5e4a774c-877e-4afd-9f20-9252761f91b2)

Attempted: texlive.combined.scheme-basic

Partial log (click to expand)
```
'/nix/store/w98k4m7pfjhrcvvx05rk0600m319n07s-texlive-combined-basic-2018/bin/updmap-user' -> '/nix/store/inkiad0nm0764a9dvk22yshdcj3rcn11-texlive-tetex-3.0/scripts/texlive/updmap-user.sh'
Wrapping './bin/fmtutil-user' and patching shebang '/bin/sh'
Wrapping './bin/mptopdf' and patching weird perl shebang
Wrapping './bin/pdfatfi' and patching shebang '/usr/bin/env perl'
Wrapping './bin/rungs' and patching shebang '/usr/bin/env texlua'
Wrapping './bin/simpdftex' and patching shebang '/bin/sh'
Wrapping './bin/updmap-user' and patching shebang '/bin/sh'
/nix/store/8l43bcdnadw7f5hwg3r5prdlz2bgm7nv-stdenv-linux/setup: line 1418: mtxrun: command not found
builder for '/nix/store/x0sn4g0rbqbcf66k6ld61rmnaf4fqxwm-texlive-combined-basic-2018.drv' failed with exit code 127
error: build of '/nix/store/x0sn4g0rbqbcf66k6ld61rmnaf4fqxwm-texlive-combined-basic-2018.drv' failed
```
