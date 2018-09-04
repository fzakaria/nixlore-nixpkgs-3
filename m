From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nullidentdmod: Init at 1.3
Date: Tue, 04 Sep 2018 16:50:50 +0000
Message-ID: <46040.c418440015@nixpkgs.nixlore.dev>
In-Reply-To: <46040@nixpkgs.nixlore.dev>
References: <46040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46040#issuecomment-418440015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46040&attempt_id=54819eff-bc6a-42ed-ad19-c1e5093797e8)

Attempted: nullidentdmod

Partial log (click to expand)
```
gcc -o nullidentdmod nullidentdmod.o -D_POSIX_SOURCE -std=c99 -Wall -Os
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6mnlbmq5jda5ry6ri76ls7vc6xya0avy-nullidentdmod-1.3
shrinking /nix/store/6mnlbmq5jda5ry6ri76ls7vc6xya0avy-nullidentdmod-1.3/bin/nullidentdmod
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6mnlbmq5jda5ry6ri76ls7vc6xya0avy-nullidentdmod-1.3/bin
patching script interpreter paths in /nix/store/6mnlbmq5jda5ry6ri76ls7vc6xya0avy-nullidentdmod-1.3
checking for references to /build in /nix/store/6mnlbmq5jda5ry6ri76ls7vc6xya0avy-nullidentdmod-1.3...
/nix/store/6mnlbmq5jda5ry6ri76ls7vc6xya0avy-nullidentdmod-1.3
```
