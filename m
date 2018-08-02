From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Thu, 02 Aug 2018 04:16:02 +0000
Message-ID: <40826.c409800504@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-409800504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40826&attempt_id=12310fde-a110-42a5-b829-eecac1ae6696)

Attempted: texlive.bin

Partial log (click to expand)
```
'/nix/store/baij7ryp2a5yrglhmgppwd1yzh5qj15q-texlive-combined-2017/bin/updmap-sys' -> '/nix/store/nmgd8svnvcxszxfxznc3424ch1kmk6xv-texlive-tetex-3.0/scripts/texlive/updmap-sys.sh'
'/nix/store/baij7ryp2a5yrglhmgppwd1yzh5qj15q-texlive-combined-2017/bin/updmap-user' -> '/nix/store/nmgd8svnvcxszxfxznc3424ch1kmk6xv-texlive-tetex-3.0/scripts/texlive/updmap-user.sh'
Wrapping './bin/fmtutil-user' and patching shebang '/bin/sh'
Wrapping './bin/mptopdf' and patching weird perl shebang
Wrapping './bin/pdfatfi' and patching shebang '/usr/bin/env perl'
Wrapping './bin/rungs' and patching shebang '/usr/bin/env texlua'
Wrapping './bin/simpdftex' and patching shebang '/bin/sh'
Wrapping './bin/updmap-user' and patching shebang '/bin/sh'
cannot build derivation '/nix/store/dfjd3kwxb6pkasqrph3d22w0p5wj5dnb-texlive-xindy.bin-2017.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dfjd3kwxb6pkasqrph3d22w0p5wj5dnb-texlive-xindy.bin-2017.drv' failed
```
