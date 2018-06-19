From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagemon: 0.01.12 -> 0.01.13
Date: Tue, 19 Jun 2018 11:46:13 +0000
Message-ID: <42225.c398370583@nixpkgs.nixlore.dev>
In-Reply-To: <42225@nixpkgs.nixlore.dev>
References: <42225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42225#issuecomment-398370583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42225&attempt_id=8d2de870-97f2-4ff0-948f-093a09eb7326)

Attempted: pagemon

Partial log (click to expand)
```
cp pagemon.8.gz /nix/store/p0604d65am1qzqlr90l6k16ayj3fr47h-pagemon-0.01.13/share/man/man8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p0604d65am1qzqlr90l6k16ayj3fr47h-pagemon-0.01.13
shrinking /nix/store/p0604d65am1qzqlr90l6k16ayj3fr47h-pagemon-0.01.13/bin/pagemon
gzipping man pages under /nix/store/p0604d65am1qzqlr90l6k16ayj3fr47h-pagemon-0.01.13/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p0604d65am1qzqlr90l6k16ayj3fr47h-pagemon-0.01.13/bin
patching script interpreter paths in /nix/store/p0604d65am1qzqlr90l6k16ayj3fr47h-pagemon-0.01.13
checking for references to /build in /nix/store/p0604d65am1qzqlr90l6k16ayj3fr47h-pagemon-0.01.13...
/nix/store/p0604d65am1qzqlr90l6k16ayj3fr47h-pagemon-0.01.13
```
