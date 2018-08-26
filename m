From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex: 0.7 -> 0.8.0
Date: Sun, 26 Aug 2018 20:12:53 +0000
Message-ID: <45639.c416067615@nixpkgs.nixlore.dev>
In-Reply-To: <45639@nixpkgs.nixlore.dev>
References: <45639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45639#issuecomment-416067615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45639&attempt_id=a31655b2-4a0a-4739-be2b-49e750c967cb)

Attempted: dex

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/3jix4cz5kqdirhc67n5gjn9cfk4xhvls-dex-0.8.0/man to /nix/store/3jix4cz5kqdirhc67n5gjn9cfk4xhvls-dex-0.8.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/3jix4cz5kqdirhc67n5gjn9cfk4xhvls-dex-0.8.0
gzipping man pages under /nix/store/3jix4cz5kqdirhc67n5gjn9cfk4xhvls-dex-0.8.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jix4cz5kqdirhc67n5gjn9cfk4xhvls-dex-0.8.0/bin
patching script interpreter paths in /nix/store/3jix4cz5kqdirhc67n5gjn9cfk4xhvls-dex-0.8.0
/nix/store/3jix4cz5kqdirhc67n5gjn9cfk4xhvls-dex-0.8.0/bin/dex: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/dpv31nky5xrvcc3lahrdpid9y0m7cijq-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/3jix4cz5kqdirhc67n5gjn9cfk4xhvls-dex-0.8.0...
/nix/store/3jix4cz5kqdirhc67n5gjn9cfk4xhvls-dex-0.8.0
```
