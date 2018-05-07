From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dash: 0.5.9.1 -> 0.5.10
Date: Mon, 07 May 2018 11:47:27 +0000
Message-ID: <40111.c387040143@nixpkgs.nixlore.dev>
In-Reply-To: <40111@nixpkgs.nixlore.dev>
References: <40111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40111#issuecomment-387040143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40111&attempt_id=3bceb70d-8610-4f6c-a757-dc29d7c3e04b)

Attempted: dash

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-dash-0.5.10.drv-0/dash-0.5.10'
make[1]: Leaving directory '/private/tmp/nix-build-dash-0.5.10.drv-0/dash-0.5.10'
post-installation fixup
gzipping man pages under /nix/store/8nbpq4x8i2vv3b52z8d2nfjp3p63ivwm-dash-0.5.10/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8nbpq4x8i2vv3b52z8d2nfjp3p63ivwm-dash-0.5.10/bin
patching script interpreter paths in /nix/store/8nbpq4x8i2vv3b52z8d2nfjp3p63ivwm-dash-0.5.10
/nix/store/8nbpq4x8i2vv3b52z8d2nfjp3p63ivwm-dash-0.5.10
```
