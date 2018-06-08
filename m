From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] 18.03/haproxy 1.8.9
Date: Fri, 08 Jun 2018 21:56:31 +0000
Message-ID: <41465.c395902481@nixpkgs.nixlore.dev>
In-Reply-To: <41465@nixpkgs.nixlore.dev>
References: <41465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41465#issuecomment-395902481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41465&attempt_id=0a617920-2279-4afd-b5d6-30d5e5e49624)

Attempted: haproxy

Partial log (click to expand)
```
moving /nix/store/s1h5j037p2c5fh3cp70cnd2z526hblq3-haproxy-1.8.9/doc to /nix/store/s1h5j037p2c5fh3cp70cnd2z526hblq3-haproxy-1.8.9/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/s1h5j037p2c5fh3cp70cnd2z526hblq3-haproxy-1.8.9
shrinking /nix/store/s1h5j037p2c5fh3cp70cnd2z526hblq3-haproxy-1.8.9/sbin/haproxy
gzipping man pages under /nix/store/s1h5j037p2c5fh3cp70cnd2z526hblq3-haproxy-1.8.9/share/man/
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s1h5j037p2c5fh3cp70cnd2z526hblq3-haproxy-1.8.9/sbin
patching script interpreter paths in /nix/store/s1h5j037p2c5fh3cp70cnd2z526hblq3-haproxy-1.8.9
checking for references to /build in /nix/store/s1h5j037p2c5fh3cp70cnd2z526hblq3-haproxy-1.8.9...
moving /nix/store/s1h5j037p2c5fh3cp70cnd2z526hblq3-haproxy-1.8.9/sbin/* to /nix/store/s1h5j037p2c5fh3cp70cnd2z526hblq3-haproxy-1.8.9/bin
/nix/store/s1h5j037p2c5fh3cp70cnd2z526hblq3-haproxy-1.8.9
```
