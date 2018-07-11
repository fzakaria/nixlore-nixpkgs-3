From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tio: 1.30 -> 1.31
Date: Wed, 11 Jul 2018 05:12:07 +0000
Message-ID: <43322.c404047050@nixpkgs.nixlore.dev>
In-Reply-To: <43322@nixpkgs.nixlore.dev>
References: <43322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43322#issuecomment-404047050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43322&attempt_id=f54c0e2a-d5c4-4d83-b597-7c77f16b05d6)

Attempted: tio

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-tio-1.31.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g2k3l1bclj1cq25aswxqzyfl0zk6637m-tio-1.31
shrinking /nix/store/g2k3l1bclj1cq25aswxqzyfl0zk6637m-tio-1.31/bin/tio
gzipping man pages under /nix/store/g2k3l1bclj1cq25aswxqzyfl0zk6637m-tio-1.31/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g2k3l1bclj1cq25aswxqzyfl0zk6637m-tio-1.31/bin 
patching script interpreter paths in /nix/store/g2k3l1bclj1cq25aswxqzyfl0zk6637m-tio-1.31
checking for references to /tmp/nix-build-tio-1.31.drv-0 in /nix/store/g2k3l1bclj1cq25aswxqzyfl0zk6637m-tio-1.31...
/nix/store/g2k3l1bclj1cq25aswxqzyfl0zk6637m-tio-1.31
```
