From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo-gui: 18.05 -> 18.08
Date: Fri, 07 Sep 2018 00:43:01 +0000
Message-ID: <46246.c419285032@nixpkgs.nixlore.dev>
In-Reply-To: <46246@nixpkgs.nixlore.dev>
References: <46246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46246#issuecomment-419285032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46246&attempt_id=c001c351-becd-41d7-90d3-3bc337a14c12)

Attempted: mediainfo-gui

Partial log (click to expand)
```
make[2]: Leaving directory '/build/MediaInfo/Project/GNU/GUI'
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/GUI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zs0l9g7phz6lk1gj74z72s6y2k58id2z-mediainfo-gui-18.08
shrinking /nix/store/zs0l9g7phz6lk1gj74z72s6y2k58id2z-mediainfo-gui-18.08/bin/mediainfo-gui
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zs0l9g7phz6lk1gj74z72s6y2k58id2z-mediainfo-gui-18.08/bin
patching script interpreter paths in /nix/store/zs0l9g7phz6lk1gj74z72s6y2k58id2z-mediainfo-gui-18.08
checking for references to /build in /nix/store/zs0l9g7phz6lk1gj74z72s6y2k58id2z-mediainfo-gui-18.08...
/nix/store/zs0l9g7phz6lk1gj74z72s6y2k58id2z-mediainfo-gui-18.08
```
