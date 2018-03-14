From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 6.35 -> 6.36
Date: Wed, 14 Mar 2018 21:52:26 +0000
Message-ID: <37027.c373187183@nixpkgs.nixlore.dev>
In-Reply-To: <37027@nixpkgs.nixlore.dev>
References: <37027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37027#issuecomment-373187183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37027&attempt_id=0ac2590b-5365-4939-b8a3-42a062d60b57)

Attempted: ipset

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/05yb8ry7k0xyxcjq16cx0wkw1fkifb05-ipset-6.36
shrinking /nix/store/05yb8ry7k0xyxcjq16cx0wkw1fkifb05-ipset-6.36/lib/libipset.so.11.0.0
shrinking /nix/store/05yb8ry7k0xyxcjq16cx0wkw1fkifb05-ipset-6.36/sbin/ipset
gzipping man pages under /nix/store/05yb8ry7k0xyxcjq16cx0wkw1fkifb05-ipset-6.36/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/05yb8ry7k0xyxcjq16cx0wkw1fkifb05-ipset-6.36/lib  /nix/store/05yb8ry7k0xyxcjq16cx0wkw1fkifb05-ipset-6.36/sbin 
patching script interpreter paths in /nix/store/05yb8ry7k0xyxcjq16cx0wkw1fkifb05-ipset-6.36
checking for references to /tmp/nix-build-ipset-6.36.drv-0 in /nix/store/05yb8ry7k0xyxcjq16cx0wkw1fkifb05-ipset-6.36...
moving /nix/store/05yb8ry7k0xyxcjq16cx0wkw1fkifb05-ipset-6.36/sbin/* to /nix/store/05yb8ry7k0xyxcjq16cx0wkw1fkifb05-ipset-6.36/bin
/nix/store/05yb8ry7k0xyxcjq16cx0wkw1fkifb05-ipset-6.36
```
