From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Wed, 22 Aug 2018 03:41:51 +0000
Message-ID: <45432.c414899834@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-414899834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=89c7e936-2d11-450b-ae7f-5cc457a997de)

Attempted: texlive.bin

Partial log (click to expand)
```
'/nix/store/rp5gg36pfdd1vazzngcprhjnpnxqyq3z-texlive-combined-2018/bin/updmap-sys' -> '/nix/store/krydhhfq7m1jkv1s74fw43jcms9fxdij-texlive-tetex-3.0/scripts/texlive/updmap-sys.sh'
'/nix/store/rp5gg36pfdd1vazzngcprhjnpnxqyq3z-texlive-combined-2018/bin/updmap-user' -> '/nix/store/krydhhfq7m1jkv1s74fw43jcms9fxdij-texlive-tetex-3.0/scripts/texlive/updmap-user.sh'
Wrapping './bin/fmtutil-user' and patching shebang '/bin/sh'
Wrapping './bin/mptopdf' and patching weird perl shebang
Wrapping './bin/pdfatfi' and patching shebang '/usr/bin/env perl'
Wrapping './bin/rungs' and patching shebang '/usr/bin/env texlua'
Wrapping './bin/simpdftex' and patching shebang '/bin/sh'
Wrapping './bin/updmap-user' and patching shebang '/bin/sh'
cannot build derivation '/nix/store/c5g4m6x437qdyngb8x6b5kph7439vllk-texlive-xindy.bin-2018.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c5g4m6x437qdyngb8x6b5kph7439vllk-texlive-xindy.bin-2018.drv' failed
```
