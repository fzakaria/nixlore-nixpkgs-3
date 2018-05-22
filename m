From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Freeciv: enable on darwin
Date: Tue, 22 May 2018 01:22:06 +0000
Message-ID: <40904.c390833000@nixpkgs.nixlore.dev>
In-Reply-To: <40904@nixpkgs.nixlore.dev>
References: <40904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40904#issuecomment-390833000
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40904&attempt_id=0df1c77a-a317-4b3e-9bcd-04784048a027)

Attempted: freeciv, gtk2

Partial log (click to expand)
```
shrinking /nix/store/nq7ni80h0a9sql2y8c29q4sa28w08l3i-freeciv-2.5.11/bin/freeciv-server
shrinking /nix/store/nq7ni80h0a9sql2y8c29q4sa28w08l3i-freeciv-2.5.11/lib/libfreeciv-srv.so.0.0.0
shrinking /nix/store/nq7ni80h0a9sql2y8c29q4sa28w08l3i-freeciv-2.5.11/lib/libfreeciv.so.0.0.0
gzipping man pages under /nix/store/nq7ni80h0a9sql2y8c29q4sa28w08l3i-freeciv-2.5.11/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nq7ni80h0a9sql2y8c29q4sa28w08l3i-freeciv-2.5.11/lib  /nix/store/nq7ni80h0a9sql2y8c29q4sa28w08l3i-freeciv-2.5.11/bin
patching script interpreter paths in /nix/store/nq7ni80h0a9sql2y8c29q4sa28w08l3i-freeciv-2.5.11
checking for references to /build in /nix/store/nq7ni80h0a9sql2y8c29q4sa28w08l3i-freeciv-2.5.11...
/nix/store/nq7ni80h0a9sql2y8c29q4sa28w08l3i-freeciv-2.5.11
/nix/store/kb572p21gcyg29qd31ym49a6ybiabv85-gtk+-2.24.32
```
