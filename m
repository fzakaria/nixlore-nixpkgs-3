From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libngspice: 28 -> 29
Date: Mon, 19 Nov 2018 08:29:25 +0000
Message-ID: <50685.c439809713@nixpkgs.nixlore.dev>
In-Reply-To: <50685@nixpkgs.nixlore.dev>
References: <50685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50685#issuecomment-439809713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50685&attempt_id=0873d5e3-2bbf-4392-9043-a32d191e337a)

Attempted: libngspice

Partial log (click to expand)
```
shrinking /nix/store/nxl507b49ma27mxxnbgb7mad38p1rnjf-libngspice-29/lib/ngspice/xtradev.cm
shrinking /nix/store/nxl507b49ma27mxxnbgb7mad38p1rnjf-libngspice-29/lib/ngspice/analog.cm
shrinking /nix/store/nxl507b49ma27mxxnbgb7mad38p1rnjf-libngspice-29/lib/ngspice/digital.cm
shrinking /nix/store/nxl507b49ma27mxxnbgb7mad38p1rnjf-libngspice-29/lib/ngspice/spice2poly.cm
shrinking /nix/store/nxl507b49ma27mxxnbgb7mad38p1rnjf-libngspice-29/bin/cmpp
gzipping man pages under /nix/store/nxl507b49ma27mxxnbgb7mad38p1rnjf-libngspice-29/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxl507b49ma27mxxnbgb7mad38p1rnjf-libngspice-29/lib  /nix/store/nxl507b49ma27mxxnbgb7mad38p1rnjf-libngspice-29/bin
patching script interpreter paths in /nix/store/nxl507b49ma27mxxnbgb7mad38p1rnjf-libngspice-29
checking for references to /build in /nix/store/nxl507b49ma27mxxnbgb7mad38p1rnjf-libngspice-29...
```
