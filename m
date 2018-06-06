From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 18.03.00 -> 18.05.00
Date: Wed, 06 Jun 2018 11:43:34 +0000
Message-ID: <41563.c395039753@nixpkgs.nixlore.dev>
In-Reply-To: <41563@nixpkgs.nixlore.dev>
References: <41563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41563#issuecomment-395039753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41563&attempt_id=d1023157-2ebf-4708-9a26-370ee51a9f72)

Attempted: fwts

Partial log (click to expand)
```
shrinking /nix/store/zq085hbyp8r6gvpyayn93p0rfik1s42z-fwts-18.05.00/bin/fwts
shrinking /nix/store/zq085hbyp8r6gvpyayn93p0rfik1s42z-fwts-18.05.00/lib/fwts/libfwtsacpica.so.1.0.0
shrinking /nix/store/zq085hbyp8r6gvpyayn93p0rfik1s42z-fwts-18.05.00/lib/fwts/libfwts.so.1.0.0
shrinking /nix/store/zq085hbyp8r6gvpyayn93p0rfik1s42z-fwts-18.05.00/lib/fwts/libfwtsiasl.so.1.0.0
gzipping man pages under /nix/store/zq085hbyp8r6gvpyayn93p0rfik1s42z-fwts-18.05.00/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zq085hbyp8r6gvpyayn93p0rfik1s42z-fwts-18.05.00/lib  /nix/store/zq085hbyp8r6gvpyayn93p0rfik1s42z-fwts-18.05.00/bin
patching script interpreter paths in /nix/store/zq085hbyp8r6gvpyayn93p0rfik1s42z-fwts-18.05.00
checking for references to /build in /nix/store/zq085hbyp8r6gvpyayn93p0rfik1s42z-fwts-18.05.00...
/nix/store/zq085hbyp8r6gvpyayn93p0rfik1s42z-fwts-18.05.00
```
