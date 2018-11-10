From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: 2.12.6.8 -> 2.12.7.1
Date: Sat, 10 Nov 2018 14:18:57 +0000
Message-ID: <50173.c437587032@nixpkgs.nixlore.dev>
In-Reply-To: <50173@nixpkgs.nixlore.dev>
References: <50173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50173#issuecomment-437587032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50173&attempt_id=b115d021-d0bb-4e39-b56d-018324d2757a)

Attempted: calc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/b6nchm4m96p2cgcj1llajjxwvh407716-calc-2.12.7.1
shrinking /nix/store/b6nchm4m96p2cgcj1llajjxwvh407716-calc-2.12.7.1/lib/libcustcalc.so.2.12.7.1
shrinking /nix/store/b6nchm4m96p2cgcj1llajjxwvh407716-calc-2.12.7.1/lib/libcalc.so.2.12.7.1
shrinking /nix/store/b6nchm4m96p2cgcj1llajjxwvh407716-calc-2.12.7.1/bin/calc
gzipping man pages under /nix/store/b6nchm4m96p2cgcj1llajjxwvh407716-calc-2.12.7.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6nchm4m96p2cgcj1llajjxwvh407716-calc-2.12.7.1/lib  /nix/store/b6nchm4m96p2cgcj1llajjxwvh407716-calc-2.12.7.1/bin
patching script interpreter paths in /nix/store/b6nchm4m96p2cgcj1llajjxwvh407716-calc-2.12.7.1
checking for references to /build in /nix/store/b6nchm4m96p2cgcj1llajjxwvh407716-calc-2.12.7.1...
/nix/store/b6nchm4m96p2cgcj1llajjxwvh407716-calc-2.12.7.1
```
