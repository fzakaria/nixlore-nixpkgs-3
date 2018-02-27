From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpfm: 4.8.0 -> 4.9.0
Date: Tue, 27 Feb 2018 06:02:24 +0000
Message-ID: <35794.c368757535@nixpkgs.nixlore.dev>
In-Reply-To: <35794@nixpkgs.nixlore.dev>
References: <35794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35794#issuecomment-368757535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35794&attempt_id=b2aa39f9-85ab-485d-b170-5ef2a29ea720)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-libpfm-4.9.0.drv-0/libpfm-4.9.0/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3nyn4vl383r9m140mvphm8dvsyhn8pj0-libpfm-4.9.0
shrinking /nix/store/3nyn4vl383r9m140mvphm8dvsyhn8pj0-libpfm-4.9.0/lib/libpfm.so.4.9.0
gzipping man pages under /nix/store/3nyn4vl383r9m140mvphm8dvsyhn8pj0-libpfm-4.9.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3nyn4vl383r9m140mvphm8dvsyhn8pj0-libpfm-4.9.0/lib 
patching script interpreter paths in /nix/store/3nyn4vl383r9m140mvphm8dvsyhn8pj0-libpfm-4.9.0
checking for references to /tmp/nix-build-libpfm-4.9.0.drv-0 in /nix/store/3nyn4vl383r9m140mvphm8dvsyhn8pj0-libpfm-4.9.0...
/nix/store/3nyn4vl383r9m140mvphm8dvsyhn8pj0-libpfm-4.9.0
```
