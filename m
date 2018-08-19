From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: 0.16.1 -> 0.16.2
Date: Sun, 19 Aug 2018 10:52:11 +0000
Message-ID: <45279.c414119370@nixpkgs.nixlore.dev>
In-Reply-To: <45279@nixpkgs.nixlore.dev>
References: <45279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45279#issuecomment-414119370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45279&attempt_id=9d472c10-3962-4f08-9abf-843b17790b76)

Attempted: particl-qt

Partial log (click to expand)
```
shrinking /nix/store/7lz8wvhrkhf01z6ngj1kfdi0fqfglyz0-particl-qt-0.16.2.0/bin/test_particl-qt
shrinking /nix/store/7lz8wvhrkhf01z6ngj1kfdi0fqfglyz0-particl-qt-0.16.2.0/bin/test_particl
shrinking /nix/store/7lz8wvhrkhf01z6ngj1kfdi0fqfglyz0-particl-qt-0.16.2.0/bin/bench_particl
gzipping man pages under /nix/store/7lz8wvhrkhf01z6ngj1kfdi0fqfglyz0-particl-qt-0.16.2.0/share/man/
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7lz8wvhrkhf01z6ngj1kfdi0fqfglyz0-particl-qt-0.16.2.0/lib  /nix/store/7lz8wvhrkhf01z6ngj1kfdi0fqfglyz0-particl-qt-0.16.2.0/bin
patching script interpreter paths in /nix/store/7lz8wvhrkhf01z6ngj1kfdi0fqfglyz0-particl-qt-0.16.2.0
checking for references to /build in /nix/store/7lz8wvhrkhf01z6ngj1kfdi0fqfglyz0-particl-qt-0.16.2.0...
postPatchMkspecs
/nix/store/7lz8wvhrkhf01z6ngj1kfdi0fqfglyz0-particl-qt-0.16.2.0
```
