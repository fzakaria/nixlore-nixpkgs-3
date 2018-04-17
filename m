From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edbrowse: 3.7.2 -> 3.7.3
Date: Tue, 17 Apr 2018 12:40:17 +0000
Message-ID: <39065.c381977655@nixpkgs.nixlore.dev>
In-Reply-To: <39065@nixpkgs.nixlore.dev>
References: <39065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39065#issuecomment-381977655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39065&attempt_id=d5522a6a-310f-43f6-be93-0e555d17afbb)

Attempted: edbrowse

Partial log (click to expand)
```
install -Dm755 edbrowse /nix/store/w057l445jk9l35d2z1pql5jwcp1p1y0y-edbrowse-3.7.3/bin/edbrowse
make: Leaving directory '/build/source/src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w057l445jk9l35d2z1pql5jwcp1p1y0y-edbrowse-3.7.3
shrinking /nix/store/w057l445jk9l35d2z1pql5jwcp1p1y0y-edbrowse-3.7.3/bin/edbrowse
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w057l445jk9l35d2z1pql5jwcp1p1y0y-edbrowse-3.7.3/bin
patching script interpreter paths in /nix/store/w057l445jk9l35d2z1pql5jwcp1p1y0y-edbrowse-3.7.3
checking for references to /build in /nix/store/w057l445jk9l35d2z1pql5jwcp1p1y0y-edbrowse-3.7.3...
/nix/store/w057l445jk9l35d2z1pql5jwcp1p1y0y-edbrowse-3.7.3
```
