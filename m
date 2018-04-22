From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enhanced-ctorrent: fix CVE-2009-1759
Date: Sun, 22 Apr 2018 21:42:29 +0000
Message-ID: <39311.c383414651@nixpkgs.nixlore.dev>
In-Reply-To: <39311@nixpkgs.nixlore.dev>
References: <39311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39311#issuecomment-383414651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39311&attempt_id=762a6e3b-02e5-4716-a13e-f301d32afa64)

Attempted: enhanced-ctorrent

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/ctorrent-dnh3.3.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5vc8pnxg3dnkp68sgpcc4dagrgpsrfnw-enhanced-ctorrent
shrinking /nix/store/5vc8pnxg3dnkp68sgpcc4dagrgpsrfnw-enhanced-ctorrent/bin/ctorrent
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vc8pnxg3dnkp68sgpcc4dagrgpsrfnw-enhanced-ctorrent/bin
patching script interpreter paths in /nix/store/5vc8pnxg3dnkp68sgpcc4dagrgpsrfnw-enhanced-ctorrent
checking for references to /build in /nix/store/5vc8pnxg3dnkp68sgpcc4dagrgpsrfnw-enhanced-ctorrent...
/nix/store/5vc8pnxg3dnkp68sgpcc4dagrgpsrfnw-enhanced-ctorrent
```
