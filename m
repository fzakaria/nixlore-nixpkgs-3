From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinc: remove unnecessary networking.interfaces
Date: Thu, 18 Oct 2018 20:59:11 +0000
Message-ID: <48682.c431160938@nixpkgs.nixlore.dev>
In-Reply-To: <48682@nixpkgs.nixlore.dev>
References: <48682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48682#issuecomment-431160938
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48682&attempt_id=b93fca2e-99da-4365-b02d-22314eed9a00)

Attempted: tinc

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-tinc-1.0.35.drv-0/tinc-1.0.35'
make[1]: Leaving directory '/private/tmp/nix-build-tinc-1.0.35.drv-0/tinc-1.0.35'
post-installation fixup
gzipping man pages under /nix/store/7jax3qbiprpdwmkaiip25as7v6z6d1lz-tinc-1.0.35/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7jax3qbiprpdwmkaiip25as7v6z6d1lz-tinc-1.0.35/sbin
patching script interpreter paths in /nix/store/7jax3qbiprpdwmkaiip25as7v6z6d1lz-tinc-1.0.35
moving /nix/store/7jax3qbiprpdwmkaiip25as7v6z6d1lz-tinc-1.0.35/sbin/* to /nix/store/7jax3qbiprpdwmkaiip25as7v6z6d1lz-tinc-1.0.35/bin
```
