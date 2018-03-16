From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backintime-common: 1.1.12 -> 1.1.24
Date: Fri, 16 Mar 2018 12:14:00 +0000
Message-ID: <37167.c373695526@nixpkgs.nixlore.dev>
In-Reply-To: <37167@nixpkgs.nixlore.dev>
References: <37167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37167#issuecomment-373695526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37167&attempt_id=0d5f3acc-1d56-4261-9ef4-24f38a10faed)

Attempted: backintime-common

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yavmyqbfivvh3sv7m89v5iq8a9sab988-backintime-common-1.1.24
gzipping man pages under /nix/store/yavmyqbfivvh3sv7m89v5iq8a9sab988-backintime-common-1.1.24/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yavmyqbfivvh3sv7m89v5iq8a9sab988-backintime-common-1.1.24/bin
patching script interpreter paths in /nix/store/yavmyqbfivvh3sv7m89v5iq8a9sab988-backintime-common-1.1.24
/nix/store/yavmyqbfivvh3sv7m89v5iq8a9sab988-backintime-common-1.1.24/bin/.backintime-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/yavmyqbfivvh3sv7m89v5iq8a9sab988-backintime-common-1.1.24/bin/backintime-askpass: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/yavmyqbfivvh3sv7m89v5iq8a9sab988-backintime-common-1.1.24...
/nix/store/yavmyqbfivvh3sv7m89v5iq8a9sab988-backintime-common-1.1.24
```
