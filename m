From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwts: 18.02.00 -> 18.03.00
Date: Sat, 31 Mar 2018 17:19:17 +0000
Message-ID: <38238.c377708876@nixpkgs.nixlore.dev>
In-Reply-To: <38238@nixpkgs.nixlore.dev>
References: <38238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38238#issuecomment-377708876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38238&attempt_id=1b1de00c-cac0-4565-b840-1e9c4d8c4a90)

Attempted: fwts

Partial log (click to expand)
```
shrinking /nix/store/nj8ibkgdd5clvzb828997gbm37khn516-fwts-18.03.00/bin/fwts
shrinking /nix/store/nj8ibkgdd5clvzb828997gbm37khn516-fwts-18.03.00/lib/fwts/libfwtsacpica.so.1.0.0
shrinking /nix/store/nj8ibkgdd5clvzb828997gbm37khn516-fwts-18.03.00/lib/fwts/libfwts.so.1.0.0
shrinking /nix/store/nj8ibkgdd5clvzb828997gbm37khn516-fwts-18.03.00/lib/fwts/libfwtsiasl.so.1.0.0
gzipping man pages under /nix/store/nj8ibkgdd5clvzb828997gbm37khn516-fwts-18.03.00/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nj8ibkgdd5clvzb828997gbm37khn516-fwts-18.03.00/lib  /nix/store/nj8ibkgdd5clvzb828997gbm37khn516-fwts-18.03.00/bin
patching script interpreter paths in /nix/store/nj8ibkgdd5clvzb828997gbm37khn516-fwts-18.03.00
checking for references to /build in /nix/store/nj8ibkgdd5clvzb828997gbm37khn516-fwts-18.03.00...
/nix/store/nj8ibkgdd5clvzb828997gbm37khn516-fwts-18.03.00
```
