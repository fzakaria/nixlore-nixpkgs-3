From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcurve: init at 1.9
Date: Mon, 12 Nov 2018 04:42:47 +0000
Message-ID: <49356.c437753846@nixpkgs.nixlore.dev>
In-Reply-To: <49356@nixpkgs.nixlore.dev>
References: <49356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49356#issuecomment-437753846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49356&attempt_id=935da5c8-4733-4f85-89ca-f52ea9aac23f)

Attempted: qtcurve

Partial log (click to expand)
```
shrinking /nix/store/h76yxfravfzi6v2g95x6xajrrxqny04j-qtcurve-1.9/lib/libqtcurve-cairo.so.1.0
shrinking /nix/store/h76yxfravfzi6v2g95x6xajrrxqny04j-qtcurve-1.9/lib/libqtcurve-utils.so.2.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h76yxfravfzi6v2g95x6xajrrxqny04j-qtcurve-1.9/lib
patching script interpreter paths in /nix/store/h76yxfravfzi6v2g95x6xajrrxqny04j-qtcurve-1.9
/nix/store/h76yxfravfzi6v2g95x6xajrrxqny04j-qtcurve-1.9/share/themes/QtCurve/gtk-2.0/map_kde_icons.pl: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/bzgcpj9fijmlxgjaa72fjys7m3ycijy8-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/h76yxfravfzi6v2g95x6xajrrxqny04j-qtcurve-1.9...
postPatchMkspecs
postPatchMkspecs
/nix/store/h76yxfravfzi6v2g95x6xajrrxqny04j-qtcurve-1.9
```
