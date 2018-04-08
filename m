From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcraw: 9.26.0 -> 9.27.0
Date: Sun, 08 Apr 2018 00:08:27 +0000
Message-ID: <38579.c379508235@nixpkgs.nixlore.dev>
In-Reply-To: <38579@nixpkgs.nixlore.dev>
References: <38579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38579#issuecomment-379508235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38579&attempt_id=47a70b22-2470-44cd-b587-b0c1dead0852)

Attempted: dcraw

Partial log (click to expand)
```
make: Nothing to be done for 'install'.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jlpn3mlkjpdkxwssa2lx86ikfi67ah68-dcraw-9.27.0
shrinking /nix/store/jlpn3mlkjpdkxwssa2lx86ikfi67ah68-dcraw-9.27.0/bin/dcraw
gzipping man pages under /nix/store/jlpn3mlkjpdkxwssa2lx86ikfi67ah68-dcraw-9.27.0/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jlpn3mlkjpdkxwssa2lx86ikfi67ah68-dcraw-9.27.0/bin
patching script interpreter paths in /nix/store/jlpn3mlkjpdkxwssa2lx86ikfi67ah68-dcraw-9.27.0
checking for references to /build in /nix/store/jlpn3mlkjpdkxwssa2lx86ikfi67ah68-dcraw-9.27.0...
/nix/store/jlpn3mlkjpdkxwssa2lx86ikfi67ah68-dcraw-9.27.0
```
