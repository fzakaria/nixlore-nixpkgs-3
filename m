From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic-rest-server: init at 0.9.7
Date: Tue, 10 Apr 2018 09:33:48 +0000
Message-ID: <38677.c380036738@nixpkgs.nixlore.dev>
In-Reply-To: <38677@nixpkgs.nixlore.dev>
References: <38677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38677#issuecomment-380036738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38677&attempt_id=8d911bb3-4279-4dea-94c8-3402a528eac8)

Attempted: restic-rest-server

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/syvdgziki033n157r57s5pxfd26sr1l1-restic-rest-server-0.9.7-bin
shrinking /nix/store/syvdgziki033n157r57s5pxfd26sr1l1-restic-rest-server-0.9.7-bin/bin/rest-server
cannot find section .dynamic
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/syvdgziki033n157r57s5pxfd26sr1l1-restic-rest-server-0.9.7-bin/bin
patching script interpreter paths in /nix/store/syvdgziki033n157r57s5pxfd26sr1l1-restic-rest-server-0.9.7-bin
checking for references to /build in /nix/store/syvdgziki033n157r57s5pxfd26sr1l1-restic-rest-server-0.9.7-bin...
cannot find section .dynamic
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
/nix/store/syvdgziki033n157r57s5pxfd26sr1l1-restic-rest-server-0.9.7-bin
```
