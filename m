From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Mon, 27 Aug 2018 13:44:09 +0000
Message-ID: <45432.c416231190@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416231190
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=de3d2772-67f7-494e-a517-b6d95f421dde)

Attempted: texlive.combined.scheme-basic

Partial log (click to expand)
```
'/nix/store/950pml8vwp7600d0490sb8yxbqqxvkg8-texlive-combined-basic-2018/bin/rungs' -> '/nix/store/qhmxgxmcajhdvwiy1l1nb46wg22sijmz-texlive-texlive-scripts-2018/scripts/texlive/rungs.tlu'
'/nix/store/950pml8vwp7600d0490sb8yxbqqxvkg8-texlive-combined-basic-2018/bin/updmap-sys' -> '/nix/store/inkiad0nm0764a9dvk22yshdcj3rcn11-texlive-tetex-3.0/scripts/texlive/updmap-sys.sh'
'/nix/store/950pml8vwp7600d0490sb8yxbqqxvkg8-texlive-combined-basic-2018/bin/updmap-user' -> '/nix/store/inkiad0nm0764a9dvk22yshdcj3rcn11-texlive-tetex-3.0/scripts/texlive/updmap-user.sh'
Wrapping './bin/fmtutil-user' and patching shebang '/bin/sh'
Wrapping './bin/mptopdf' and patching weird perl shebang
Wrapping './bin/pdfatfi' and patching shebang '/usr/bin/env perl'
Wrapping './bin/rungs' and patching shebang '/usr/bin/env texlua'
Wrapping './bin/simpdftex' and patching shebang '/bin/sh'
Wrapping './bin/updmap-user' and patching shebang '/bin/sh'
/nix/store/950pml8vwp7600d0490sb8yxbqqxvkg8-texlive-combined-basic-2018
```
