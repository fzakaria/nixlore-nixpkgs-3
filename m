From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.23.1 -> 3.24.0
Date: Thu, 14 Jun 2018 14:28:58 +0000
Message-ID: <41961.c397316124@nixpkgs.nixlore.dev>
In-Reply-To: <41961@nixpkgs.nixlore.dev>
References: <41961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41961#issuecomment-397316124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41961&attempt_id=bc440fef-6808-46a2-a4b2-6b0d1aad5a77)

Attempted: sqlite

Partial log (click to expand)
```
cannot build derivation '/nix/store/59yaykgvn1947xhbka2n8cxfsrz3n0ja-libev-4.24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/657ay83id9kjq2l7alsl1ikdwpgy5njn-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/asigyp2in2cjj9rcy4jhrnhknhfk5p7g-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/20hbgyhynwbn63rzglmpwv8sq122ki8j-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/d9vdf0751809p5i08yn43ks15zjya622-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/h7b1bcbkg7dhykp57mir62ndwhm9xdsx-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/pzcpl3qlwhgf5kk56p9lkhdzdsynxzi6-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/aj5rkd3p6cw5l0h9xh1wb8n4n5snmsb2-sqlite-autoconf-3240000.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/xrg5f443m5xa6masdcvvyidwfz3s5y5s-sqlite-3.24.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/xrg5f443m5xa6masdcvvyidwfz3s5y5s-sqlite-3.24.0.drv' failed
```
