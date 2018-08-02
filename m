From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbdb: 0.46 -> 0.47
Date: Thu, 02 Aug 2018 20:15:41 +0000
Message-ID: <44376.c410054020@nixpkgs.nixlore.dev>
In-Reply-To: <44376@nixpkgs.nixlore.dev>
References: <44376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44376#issuecomment-410054020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44376&attempt_id=9fde6aad-48e5-4178-ba9a-f621688399ae)

Attempted: lbdb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ba8533d5q7i0cxai7yfwhv9ns7w45drw-lbdb-0.47
shrinking /nix/store/ba8533d5q7i0cxai7yfwhv9ns7w45drw-lbdb-0.47/lib/qpto8bit
shrinking /nix/store/ba8533d5q7i0cxai7yfwhv9ns7w45drw-lbdb-0.47/lib/fetchaddr
shrinking /nix/store/ba8533d5q7i0cxai7yfwhv9ns7w45drw-lbdb-0.47/bin/lbdb_dotlock
gzipping man pages under /nix/store/ba8533d5q7i0cxai7yfwhv9ns7w45drw-lbdb-0.47/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ba8533d5q7i0cxai7yfwhv9ns7w45drw-lbdb-0.47/lib  /nix/store/ba8533d5q7i0cxai7yfwhv9ns7w45drw-lbdb-0.47/bin
patching script interpreter paths in /nix/store/ba8533d5q7i0cxai7yfwhv9ns7w45drw-lbdb-0.47
checking for references to /build in /nix/store/ba8533d5q7i0cxai7yfwhv9ns7w45drw-lbdb-0.47...
/nix/store/ba8533d5q7i0cxai7yfwhv9ns7w45drw-lbdb-0.47
```
