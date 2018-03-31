From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop: patch for musl
Date: Sat, 31 Mar 2018 06:40:54 +0000
Message-ID: <38179.c377670949@nixpkgs.nixlore.dev>
In-Reply-To: <38179@nixpkgs.nixlore.dev>
References: <38179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38179#issuecomment-377670949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38179&attempt_id=d205d9e0-9848-4157-8ca1-a3c4b63cfe1a)

Attempted: powertop

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/b9xqfvi4a3rp2nwj0mfylf5nyfx76h7n-powertop-2.9/sbin
patching script interpreter paths in /nix/store/b9xqfvi4a3rp2nwj0mfylf5nyfx76h7n-powertop-2.9
checking for references to /build in /nix/store/b9xqfvi4a3rp2nwj0mfylf5nyfx76h7n-powertop-2.9...
moving /nix/store/b9xqfvi4a3rp2nwj0mfylf5nyfx76h7n-powertop-2.9/sbin/* to /nix/store/b9xqfvi4a3rp2nwj0mfylf5nyfx76h7n-powertop-2.9/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/cgij34hxsyg2vy04z029r9ss8wasxi5g-powertop-2.9-man
gzipping man pages under /nix/store/cgij34hxsyg2vy04z029r9ss8wasxi5g-powertop-2.9-man/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cgij34hxsyg2vy04z029r9ss8wasxi5g-powertop-2.9-man
checking for references to /build in /nix/store/cgij34hxsyg2vy04z029r9ss8wasxi5g-powertop-2.9-man...
/nix/store/b9xqfvi4a3rp2nwj0mfylf5nyfx76h7n-powertop-2.9
```
