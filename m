From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom: 0.11 -> 1.1
Date: Thu, 20 Sep 2018 22:40:32 +0000
Message-ID: <47071.c423357315@nixpkgs.nixlore.dev>
In-Reply-To: <47071@nixpkgs.nixlore.dev>
References: <47071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47071#issuecomment-423357315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47071&attempt_id=d1c12bcf-3605-487d-b9f6-1432e25ef4fd)

Attempted: earlyoom

Partial log (click to expand)
```
gcc  -Wall -Wextra -DVERSION=\"1.1\" -g -fstack-protector-all -std=gnu99 -o earlyoom sanitize.c main.c kill.c meminfo.c
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6s9wgzpnchz2fnrrcf257mh590582d3i-earlyoom-1.1
shrinking /nix/store/6s9wgzpnchz2fnrrcf257mh590582d3i-earlyoom-1.1/bin/earlyoom
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6s9wgzpnchz2fnrrcf257mh590582d3i-earlyoom-1.1/bin
patching script interpreter paths in /nix/store/6s9wgzpnchz2fnrrcf257mh590582d3i-earlyoom-1.1
checking for references to /build in /nix/store/6s9wgzpnchz2fnrrcf257mh590582d3i-earlyoom-1.1...
/nix/store/6s9wgzpnchz2fnrrcf257mh590582d3i-earlyoom-1.1
```
