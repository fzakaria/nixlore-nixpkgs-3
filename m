From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.8.3 -> 1.8.4
Date: Sat, 27 Oct 2018 14:41:44 +0000
Message-ID: <49268.c433626435@nixpkgs.nixlore.dev>
In-Reply-To: <49268@nixpkgs.nixlore.dev>
References: <49268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49268#issuecomment-433626435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49268&attempt_id=1601a8f3-bb5d-4e05-96b0-7921fc277688)

Attempted: libupnp

Partial log (click to expand)
```
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/1x783lm12c4ha0p879005aji50f9nmxq-libupnp-1.8.4/lib/pkgconfig'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 libupnp.pc '/nix/store/1x783lm12c4ha0p879005aji50f9nmxq-libupnp-1.8.4/lib/pkgconfig'
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libupnp-1.8.4.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-libupnp-1.8.4.drv-0/source'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1x783lm12c4ha0p879005aji50f9nmxq-libupnp-1.8.4/lib
patching script interpreter paths in /nix/store/1x783lm12c4ha0p879005aji50f9nmxq-libupnp-1.8.4
/nix/store/1x783lm12c4ha0p879005aji50f9nmxq-libupnp-1.8.4
```
