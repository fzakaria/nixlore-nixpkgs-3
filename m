From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gp2c: 0.0.10pl1 -> 0.0.11
Date: Sun, 22 Jul 2018 01:22:01 +0000
Message-ID: <43941.c406834348@nixpkgs.nixlore.dev>
In-Reply-To: <43941@nixpkgs.nixlore.dev>
References: <43941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43941#issuecomment-406834348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43941&attempt_id=511abae1-4833-47a6-b009-39980f44c4ad)

Attempted: gp2c

Partial log (click to expand)
```
make[1]: Leaving directory '/build/gp2c-0.0.11'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dw21b8pxqvavivj78k6qmpiymmzp5m11-gp2c-0.0.11
shrinking /nix/store/dw21b8pxqvavivj78k6qmpiymmzp5m11-gp2c-0.0.11/bin/gp2c
gzipping man pages under /nix/store/dw21b8pxqvavivj78k6qmpiymmzp5m11-gp2c-0.0.11/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dw21b8pxqvavivj78k6qmpiymmzp5m11-gp2c-0.0.11/bin
patching script interpreter paths in /nix/store/dw21b8pxqvavivj78k6qmpiymmzp5m11-gp2c-0.0.11
/nix/store/dw21b8pxqvavivj78k6qmpiymmzp5m11-gp2c-0.0.11/bin/gp2c-run: interpreter directive changed from "/bin/sh -e" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/dw21b8pxqvavivj78k6qmpiymmzp5m11-gp2c-0.0.11...
```
