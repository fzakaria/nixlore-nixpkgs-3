From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fox_1_6: 1.6.56 -> 1.6.57
Date: Wed, 11 Apr 2018 07:07:31 +0000
Message-ID: <38730.c380349859@nixpkgs.nixlore.dev>
In-Reply-To: <38730@nixpkgs.nixlore.dev>
References: <38730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38730#issuecomment-380349859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38730&attempt_id=8f593909-78a9-4fc1-899d-ecf623642f31)

Attempted: fox_1_6

Partial log (click to expand)
```
shrinking /nix/store/afb4lf2gps3dwwf5pxsdsf9df5vgzkmg-fox-1.6.57/bin/adie
shrinking /nix/store/afb4lf2gps3dwwf5pxsdsf9df5vgzkmg-fox-1.6.57/bin/shutterbug
shrinking /nix/store/afb4lf2gps3dwwf5pxsdsf9df5vgzkmg-fox-1.6.57/bin/reswrap
gzipping man pages under /nix/store/afb4lf2gps3dwwf5pxsdsf9df5vgzkmg-fox-1.6.57/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/afb4lf2gps3dwwf5pxsdsf9df5vgzkmg-fox-1.6.57/lib  /nix/store/afb4lf2gps3dwwf5pxsdsf9df5vgzkmg-fox-1.6.57/bin
patching script interpreter paths in /nix/store/afb4lf2gps3dwwf5pxsdsf9df5vgzkmg-fox-1.6.57
/nix/store/afb4lf2gps3dwwf5pxsdsf9df5vgzkmg-fox-1.6.57/bin/fox-config: interpreter directive changed from " /bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/afb4lf2gps3dwwf5pxsdsf9df5vgzkmg-fox-1.6.57...
/nix/store/afb4lf2gps3dwwf5pxsdsf9df5vgzkmg-fox-1.6.57
```
