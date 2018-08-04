From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various elementary necessaries
Date: Sat, 04 Aug 2018 22:22:33 +0000
Message-ID: <44471.c410481548@nixpkgs.nixlore.dev>
In-Reply-To: <44471@nixpkgs.nixlore.dev>
References: <44471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44471#issuecomment-410481548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44471&attempt_id=7215d807-4e37-4fd6-858c-2be986bf4976)

Attempted: libunity, appstream, scour

Partial log (click to expand)
```
shrinking /nix/store/667p6i12fjj90vfachkzhqh2sp26rynl-appstream-0.12.2/bin/appstreamcli
shrinking /nix/store/667p6i12fjj90vfachkzhqh2sp26rynl-appstream-0.12.2/lib/libappstream.so.0.12.2
gzipping man pages under /nix/store/667p6i12fjj90vfachkzhqh2sp26rynl-appstream-0.12.2/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/667p6i12fjj90vfachkzhqh2sp26rynl-appstream-0.12.2/lib  /nix/store/667p6i12fjj90vfachkzhqh2sp26rynl-appstream-0.12.2/bin
patching script interpreter paths in /nix/store/667p6i12fjj90vfachkzhqh2sp26rynl-appstream-0.12.2
checking for references to /build in /nix/store/667p6i12fjj90vfachkzhqh2sp26rynl-appstream-0.12.2...
/nix/store/hgp3whvg1ivqzhisdzf7r62csqzqndv4-libunity-7.1.4
/nix/store/667p6i12fjj90vfachkzhqh2sp26rynl-appstream-0.12.2
/nix/store/kg2rm9dkgmfva0j445zbzsrgibnc9lq5-scour-0.37
```
