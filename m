From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgcrypt: fix bad locking behavior introduced in update
Date: Mon, 18 Jun 2018 02:23:50 +0000
Message-ID: <42150.c397926661@nixpkgs.nixlore.dev>
In-Reply-To: <42150@nixpkgs.nixlore.dev>
References: <42150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42150#issuecomment-397926661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42150&attempt_id=bb18fe55-bb9b-484e-a806-2571cedfb3c2)

Attempted: libgcrypt

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/v9352m12fvmsgy6m6xlg60k4rh3kwa6l-libgcrypt-1.8.3/lib
patching script interpreter paths in /nix/store/v9352m12fvmsgy6m6xlg60k4rh3kwa6l-libgcrypt-1.8.3
gzipping man pages under /nix/store/39jy6y9mssck57rzb3dcrxf1vzzrx0b8-libgcrypt-1.8.3-dev/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/39jy6y9mssck57rzb3dcrxf1vzzrx0b8-libgcrypt-1.8.3-dev/bin
patching script interpreter paths in /nix/store/39jy6y9mssck57rzb3dcrxf1vzzrx0b8-libgcrypt-1.8.3-dev
/nix/store/39jy6y9mssck57rzb3dcrxf1vzzrx0b8-libgcrypt-1.8.3-dev/bin/libgcrypt-config: interpreter directive changed from "/bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ka4pxwxcqya6yi4hqjr8nxvhipyw99sm-libgcrypt-1.8.3-info
/nix/store/v9352m12fvmsgy6m6xlg60k4rh3kwa6l-libgcrypt-1.8.3
```
