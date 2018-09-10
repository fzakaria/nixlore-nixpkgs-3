From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Add licenses
Date: Mon, 10 Sep 2018 20:38:05 +0000
Message-ID: <46497.c420052444@nixpkgs.nixlore.dev>
In-Reply-To: <46497@nixpkgs.nixlore.dev>
References: <46497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46497#issuecomment-420052444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46497&attempt_id=6dba8435-967d-4c0e-b1a0-29dc1a38fa37)

Attempted: webalizer

Partial log (click to expand)
```
/nix/store/ck0x3a6c5g3764cdsrds5h4bgy0xmfyp-coreutils-8.29/bin/install -c -m 644 sample.conf /nix/store/n5y506sajbcdq8448ixv2d64fj8pi296-webalizer-2.23-05/etc/webalizer.conf.sample
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n5y506sajbcdq8448ixv2d64fj8pi296-webalizer-2.23-05
shrinking /nix/store/n5y506sajbcdq8448ixv2d64fj8pi296-webalizer-2.23-05/bin/wcmgr
shrinking /nix/store/n5y506sajbcdq8448ixv2d64fj8pi296-webalizer-2.23-05/bin/webalizer
gzipping man pages under /nix/store/n5y506sajbcdq8448ixv2d64fj8pi296-webalizer-2.23-05/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n5y506sajbcdq8448ixv2d64fj8pi296-webalizer-2.23-05/bin
patching script interpreter paths in /nix/store/n5y506sajbcdq8448ixv2d64fj8pi296-webalizer-2.23-05
checking for references to /build in /nix/store/n5y506sajbcdq8448ixv2d64fj8pi296-webalizer-2.23-05...
```
