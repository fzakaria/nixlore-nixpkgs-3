From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwipe: 0.24 -> 0.25
Date: Thu, 20 Sep 2018 15:33:33 +0000
Message-ID: <46996.c423228813@nixpkgs.nixlore.dev>
In-Reply-To: <46996@nixpkgs.nixlore.dev>
References: <46996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46996#issuecomment-423228813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46996&attempt_id=c62581d8-cc8d-4abd-8c4e-6b72a26b6012)

Attempted: nwipe

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iihbnw52xxpd61sl5dq1ipcf3l270if5-nwipe-0.25
shrinking /nix/store/iihbnw52xxpd61sl5dq1ipcf3l270if5-nwipe-0.25/bin/nwipe
gzipping man pages under /nix/store/iihbnw52xxpd61sl5dq1ipcf3l270if5-nwipe-0.25/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iihbnw52xxpd61sl5dq1ipcf3l270if5-nwipe-0.25/bin
patching script interpreter paths in /nix/store/iihbnw52xxpd61sl5dq1ipcf3l270if5-nwipe-0.25
checking for references to /build in /nix/store/iihbnw52xxpd61sl5dq1ipcf3l270if5-nwipe-0.25...
/nix/store/iihbnw52xxpd61sl5dq1ipcf3l270if5-nwipe-0.25
```
