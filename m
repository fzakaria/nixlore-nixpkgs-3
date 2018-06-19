From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagemon: 0.01.12 -> 0.01.13
Date: Tue, 19 Jun 2018 11:46:28 +0000
Message-ID: <42225.c398370649@nixpkgs.nixlore.dev>
In-Reply-To: <42225@nixpkgs.nixlore.dev>
References: <42225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42225#issuecomment-398370649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42225&attempt_id=92e78fed-df00-4f42-82e2-449fee672fc7)

Attempted: pagemon

Partial log (click to expand)
```
cp pagemon.8.gz /nix/store/i6bq7x5lbw83spjs8irjihvrr09ygkif-pagemon-0.01.13/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i6bq7x5lbw83spjs8irjihvrr09ygkif-pagemon-0.01.13
shrinking /nix/store/i6bq7x5lbw83spjs8irjihvrr09ygkif-pagemon-0.01.13/bin/pagemon
gzipping man pages under /nix/store/i6bq7x5lbw83spjs8irjihvrr09ygkif-pagemon-0.01.13/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i6bq7x5lbw83spjs8irjihvrr09ygkif-pagemon-0.01.13/bin
patching script interpreter paths in /nix/store/i6bq7x5lbw83spjs8irjihvrr09ygkif-pagemon-0.01.13
checking for references to /build in /nix/store/i6bq7x5lbw83spjs8irjihvrr09ygkif-pagemon-0.01.13...
/nix/store/i6bq7x5lbw83spjs8irjihvrr09ygkif-pagemon-0.01.13
```
