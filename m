From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasknc: fix
Date: Wed, 20 Jun 2018 21:31:42 +0000
Message-ID: <42309.c398904177@nixpkgs.nixlore.dev>
In-Reply-To: <42309@nixpkgs.nixlore.dev>
References: <42309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42309#issuecomment-398904177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42309&attempt_id=b2c52bf1-6585-4508-a444-2597c5bc0928)

Attempted: tasknc

Partial log (click to expand)
```
install -D -m644 config /nix/store/nprfb4klwpmhdbsb86p5zvarc34vim8z-tasknc-2017-05-15/share/tasknc/config
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nprfb4klwpmhdbsb86p5zvarc34vim8z-tasknc-2017-05-15
shrinking /nix/store/nprfb4klwpmhdbsb86p5zvarc34vim8z-tasknc-2017-05-15/bin/.tasknc-wrapped
gzipping man pages under /nix/store/nprfb4klwpmhdbsb86p5zvarc34vim8z-tasknc-2017-05-15/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nprfb4klwpmhdbsb86p5zvarc34vim8z-tasknc-2017-05-15/bin
patching script interpreter paths in /nix/store/nprfb4klwpmhdbsb86p5zvarc34vim8z-tasknc-2017-05-15
checking for references to /build in /nix/store/nprfb4klwpmhdbsb86p5zvarc34vim8z-tasknc-2017-05-15...
/nix/store/nprfb4klwpmhdbsb86p5zvarc34vim8z-tasknc-2017-05-15
```
