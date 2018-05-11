From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hstr: 1.24 -> 1.25
Date: Fri, 11 May 2018 14:17:59 +0000
Message-ID: <40352.c388377277@nixpkgs.nixlore.dev>
In-Reply-To: <40352@nixpkgs.nixlore.dev>
References: <40352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40352#issuecomment-388377277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40352&attempt_id=0f596d70-a927-4097-9c21-71c3b219ef69)

Attempted: hstr

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i86rvgfqdkd1wyrpcy5y18yz1zpvlhb9-hstr-1.25
shrinking /nix/store/i86rvgfqdkd1wyrpcy5y18yz1zpvlhb9-hstr-1.25/bin/hstr
shrinking /nix/store/i86rvgfqdkd1wyrpcy5y18yz1zpvlhb9-hstr-1.25/bin/hh
gzipping man pages under /nix/store/i86rvgfqdkd1wyrpcy5y18yz1zpvlhb9-hstr-1.25/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i86rvgfqdkd1wyrpcy5y18yz1zpvlhb9-hstr-1.25/bin
patching script interpreter paths in /nix/store/i86rvgfqdkd1wyrpcy5y18yz1zpvlhb9-hstr-1.25
checking for references to /build in /nix/store/i86rvgfqdkd1wyrpcy5y18yz1zpvlhb9-hstr-1.25...
/nix/store/i86rvgfqdkd1wyrpcy5y18yz1zpvlhb9-hstr-1.25
```
