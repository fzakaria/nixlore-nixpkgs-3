From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enhanced-ctorrent: fix CVE-2009-1759
Date: Sun, 22 Apr 2018 21:41:42 +0000
Message-ID: <39311.c383414604@nixpkgs.nixlore.dev>
In-Reply-To: <39311@nixpkgs.nixlore.dev>
References: <39311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39311#issuecomment-383414604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39311&attempt_id=9b5b41bf-260c-4dfd-87c7-5e7e339938f7)

Attempted: enhanced-ctorrent

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/ctorrent-dnh3.3.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a9712pci88ysaaggw0cjn07z12dhs1ld-enhanced-ctorrent
shrinking /nix/store/a9712pci88ysaaggw0cjn07z12dhs1ld-enhanced-ctorrent/bin/ctorrent
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a9712pci88ysaaggw0cjn07z12dhs1ld-enhanced-ctorrent/bin
patching script interpreter paths in /nix/store/a9712pci88ysaaggw0cjn07z12dhs1ld-enhanced-ctorrent
checking for references to /build in /nix/store/a9712pci88ysaaggw0cjn07z12dhs1ld-enhanced-ctorrent...
/nix/store/a9712pci88ysaaggw0cjn07z12dhs1ld-enhanced-ctorrent
```
