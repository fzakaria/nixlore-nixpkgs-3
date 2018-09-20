From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fping: 4.0 -> 4.1
Date: Thu, 20 Sep 2018 20:58:48 +0000
Message-ID: <47054.c423331108@nixpkgs.nixlore.dev>
In-Reply-To: <47054@nixpkgs.nixlore.dev>
References: <47054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47054#issuecomment-423331108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47054&attempt_id=9cc87244-ccc5-4e63-8ccf-1c09ec932cdd)

Attempted: fping

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rcip6rvdkvz8dpr95fci8wdgn652vdzz-fping-4.1
shrinking /nix/store/rcip6rvdkvz8dpr95fci8wdgn652vdzz-fping-4.1/sbin/fping
gzipping man pages under /nix/store/rcip6rvdkvz8dpr95fci8wdgn652vdzz-fping-4.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rcip6rvdkvz8dpr95fci8wdgn652vdzz-fping-4.1/sbin
patching script interpreter paths in /nix/store/rcip6rvdkvz8dpr95fci8wdgn652vdzz-fping-4.1
checking for references to /build in /nix/store/rcip6rvdkvz8dpr95fci8wdgn652vdzz-fping-4.1...
moving /nix/store/rcip6rvdkvz8dpr95fci8wdgn652vdzz-fping-4.1/sbin/* to /nix/store/rcip6rvdkvz8dpr95fci8wdgn652vdzz-fping-4.1/bin
/nix/store/rcip6rvdkvz8dpr95fci8wdgn652vdzz-fping-4.1
```
