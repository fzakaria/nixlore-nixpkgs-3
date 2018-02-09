From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biosdevname: 0.7.2 -> 0.7.3
Date: Fri, 09 Feb 2018 04:48:04 +0000
Message-ID: <34757.c364334109@nixpkgs.nixlore.dev>
In-Reply-To: <34757@nixpkgs.nixlore.dev>
References: <34757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34757#issuecomment-364334109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34757&attempt_id=07a4d58e-5eb6-402a-a241-b4ed92459729)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-biosdevname-0.7.3.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m8f5k98gskrxgv6q767cq4hp4ycszkcl-biosdevname-0.7.3
shrinking /nix/store/m8f5k98gskrxgv6q767cq4hp4ycszkcl-biosdevname-0.7.3/bin/biosdevname
gzipping man pages under /nix/store/m8f5k98gskrxgv6q767cq4hp4ycszkcl-biosdevname-0.7.3/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m8f5k98gskrxgv6q767cq4hp4ycszkcl-biosdevname-0.7.3/bin 
patching script interpreter paths in /nix/store/m8f5k98gskrxgv6q767cq4hp4ycszkcl-biosdevname-0.7.3
checking for references to /tmp/nix-build-biosdevname-0.7.3.drv-0 in /nix/store/m8f5k98gskrxgv6q767cq4hp4ycszkcl-biosdevname-0.7.3...
/nix/store/m8f5k98gskrxgv6q767cq4hp4ycszkcl-biosdevname-0.7.3
```
