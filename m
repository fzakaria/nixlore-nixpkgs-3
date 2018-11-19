From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin-sipe: 1.23.3 -> 1.24.0
Date: Mon, 19 Nov 2018 02:15:39 +0000
Message-ID: <50658.c439751745@nixpkgs.nixlore.dev>
In-Reply-To: <50658@nixpkgs.nixlore.dev>
References: <50658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50658#issuecomment-439751745
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50658&attempt_id=9a157805-9ad6-45ee-b2f4-98631c027e47)

Attempted: pidgin-sipe

Partial log (click to expand)
```
Generate a DSA key pair ...
Moving /nix/store/jrpm3n821rr429bfqi313lq0982nmi9s-nss-3.40/bin to /nix/store/svasbb21py464iw93v9nx9bcbb51233c-nss-3.40-tools/bin
rmdir: failed to remove '/nix/store/jrpm3n821rr429bfqi313lq0982nmi9s-nss-3.40': Directory not empty
Moving /nix/store/svasbb21py464iw93v9nx9bcbb51233c-nss-3.40-tools/bin/nss-config to /nix/store/ns28cm5yi8sjp5xaw9y7b3d9v87i4v7f-nss-3.40-dev/bin/nss-config
rmdir: failed to remove '/nix/store/svasbb21py464iw93v9nx9bcbb51233c-nss-3.40-tools/bin': Directory not empty
Moving /nix/store/jrpm3n821rr429bfqi313lq0982nmi9s-nss-3.40/lib/libcrmf.a to /nix/store/ns28cm5yi8sjp5xaw9y7b3d9v87i4v7f-nss-3.40-dev/lib/libcrmf.a
rmdir: failed to remove '/nix/store/jrpm3n821rr429bfqi313lq0982nmi9s-nss-3.40/lib': Directory not empty
cannot build derivation '/nix/store/xxrjvnhl54aawbg1zj0wnvxiv6kk5brn-pidgin-2.13.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/21v2xn0k34b14fc7j5685lfpmnapph3w-pidgin-sipe-1.24.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/21v2xn0k34b14fc7j5685lfpmnapph3w-pidgin-sipe-1.24.0.drv' failed
```
