From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloaty: 2017-10-05 -> 2018-05-22
Date: Tue, 22 May 2018 21:51:20 +0000
Message-ID: <40940.c391152520@nixpkgs.nixlore.dev>
In-Reply-To: <40940@nixpkgs.nixlore.dev>
References: <40940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40940#issuecomment-391152520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40940&attempt_id=ecc3c880-845f-4f02-8413-6a2beb3fbac7)

Attempted: bloaty

Partial log (click to expand)
```
Total Test time (real) =   1.21 sec
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8i5l0i03011pwjvcr3g6wn4sz171xbi0-bloaty-2018-05-22
shrinking /nix/store/8i5l0i03011pwjvcr3g6wn4sz171xbi0-bloaty-2018-05-22/bin/bloaty
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8i5l0i03011pwjvcr3g6wn4sz171xbi0-bloaty-2018-05-22/lib  /nix/store/8i5l0i03011pwjvcr3g6wn4sz171xbi0-bloaty-2018-05-22/bin
patching script interpreter paths in /nix/store/8i5l0i03011pwjvcr3g6wn4sz171xbi0-bloaty-2018-05-22
checking for references to /build in /nix/store/8i5l0i03011pwjvcr3g6wn4sz171xbi0-bloaty-2018-05-22...
/nix/store/8i5l0i03011pwjvcr3g6wn4sz171xbi0-bloaty-2018-05-22
```
