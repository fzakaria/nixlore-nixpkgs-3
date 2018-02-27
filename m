From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libltc: 1.1.4 -> 1.3.0
Date: Tue, 27 Feb 2018 05:54:39 +0000
Message-ID: <35782.c368756285@nixpkgs.nixlore.dev>
In-Reply-To: <35782@nixpkgs.nixlore.dev>
References: <35782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35782#issuecomment-368756285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35782&attempt_id=55869420-0092-4d08-9164-6034835757cb)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/da8nx2clhjb5r9rshpzkvi48my50gl7r-libltc-1.3.0/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 ltc.pc '/nix/store/da8nx2clhjb5r9rshpzkvi48my50gl7r-libltc-1.3.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-libltc-1.3.0.drv-0/libltc-1.3.0'
make[1]: Leaving directory '/private/tmp/nix-build-libltc-1.3.0.drv-0/libltc-1.3.0'
post-installation fixup
gzipping man pages under /nix/store/da8nx2clhjb5r9rshpzkvi48my50gl7r-libltc-1.3.0/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/da8nx2clhjb5r9rshpzkvi48my50gl7r-libltc-1.3.0/lib
patching script interpreter paths in /nix/store/da8nx2clhjb5r9rshpzkvi48my50gl7r-libltc-1.3.0
/nix/store/da8nx2clhjb5r9rshpzkvi48my50gl7r-libltc-1.3.0
```
