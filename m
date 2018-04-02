From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnused: 4.4 -> 4.5
Date: Mon, 02 Apr 2018 14:13:57 +0000
Message-ID: <38332.c377938109@nixpkgs.nixlore.dev>
In-Reply-To: <38332@nixpkgs.nixlore.dev>
References: <38332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38332#issuecomment-377938109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38332&attempt_id=0f09517e-74c8-4cce-bf0b-e940b737af39)

Attempted: gnused

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/71dzrirkbkpna9l1mcbjjhdws2y1g1hj-gnused-4.5
shrinking /nix/store/71dzrirkbkpna9l1mcbjjhdws2y1g1hj-gnused-4.5/bin/sed
gzipping man pages under /nix/store/71dzrirkbkpna9l1mcbjjhdws2y1g1hj-gnused-4.5/share/man/
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/71dzrirkbkpna9l1mcbjjhdws2y1g1hj-gnused-4.5/bin
checking for references to /build in /nix/store/71dzrirkbkpna9l1mcbjjhdws2y1g1hj-gnused-4.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/ai7kanq9phxaq4f710zlddhws3idwf5q-gnused-4.5-info
strip is /nix/store/d1prcspbh2qsviipvnaxizcj8l3g7fpw-bootstrap-tools/bin/strip
checking for references to /build in /nix/store/ai7kanq9phxaq4f710zlddhws3idwf5q-gnused-4.5-info...
```
