From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redshift: 1.11 -> 1.12
Date: Thu, 24 May 2018 03:10:44 +0000
Message-ID: <40955.c391573924@nixpkgs.nixlore.dev>
In-Reply-To: <40955@nixpkgs.nixlore.dev>
References: <40955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40955#issuecomment-391573924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40955&attempt_id=f3a2209d-985d-425c-8350-23e0449c5000)

Attempted: redshift

Partial log (click to expand)
```
   Compiling rls-span v0.4.0
   Compiling rls-data v0.15.0
   Compiling syntax_pos v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/libsyntax_pos)
   Compiling rustc_errors v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/librustc_errors)
building of '/nix/store/dvfcr5b362ymixjjc4xcyvv7j877f89z-rustc-1.25.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/kn2f0scghqixqhh1zdkd6arl9wmyx0h5-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3slf13rvnv87wj10wb3wa2wrxgh2n594-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nzrhq1b126nrssm48s2ypiycinlm0iik-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r6s87kqlbx0xfxq6jf77fk6s093ca95x-redshift-1.12.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/r6s87kqlbx0xfxq6jf77fk6s093ca95x-redshift-1.12.drv' failed
```
