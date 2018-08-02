From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbdb: 0.46 -> 0.47
Date: Thu, 02 Aug 2018 20:15:51 +0000
Message-ID: <44376.c410054068@nixpkgs.nixlore.dev>
In-Reply-To: <44376@nixpkgs.nixlore.dev>
References: <44376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44376#issuecomment-410054068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44376&attempt_id=5f7d592b-4607-47ed-a2c3-dd3e9dd0bc73)

Attempted: lbdb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8qkcjhd1bjln6a0mjpw30hk01dp2gy47-lbdb-0.47
shrinking /nix/store/8qkcjhd1bjln6a0mjpw30hk01dp2gy47-lbdb-0.47/lib/qpto8bit
shrinking /nix/store/8qkcjhd1bjln6a0mjpw30hk01dp2gy47-lbdb-0.47/lib/fetchaddr
shrinking /nix/store/8qkcjhd1bjln6a0mjpw30hk01dp2gy47-lbdb-0.47/bin/lbdb_dotlock
gzipping man pages under /nix/store/8qkcjhd1bjln6a0mjpw30hk01dp2gy47-lbdb-0.47/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qkcjhd1bjln6a0mjpw30hk01dp2gy47-lbdb-0.47/lib  /nix/store/8qkcjhd1bjln6a0mjpw30hk01dp2gy47-lbdb-0.47/bin
patching script interpreter paths in /nix/store/8qkcjhd1bjln6a0mjpw30hk01dp2gy47-lbdb-0.47
checking for references to /build in /nix/store/8qkcjhd1bjln6a0mjpw30hk01dp2gy47-lbdb-0.47...
/nix/store/8qkcjhd1bjln6a0mjpw30hk01dp2gy47-lbdb-0.47
```
