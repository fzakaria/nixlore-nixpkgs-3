From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 1.6.3 -> 1.6.5
Date: Sun, 24 Jun 2018 19:51:42 +0000
Message-ID: <42369.c399782772@nixpkgs.nixlore.dev>
In-Reply-To: <42369@nixpkgs.nixlore.dev>
References: <42369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42369#issuecomment-399782772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42369&attempt_id=4ab11a0e-d9d9-40be-b256-a3a3689d7ff5)

Attempted: php70Packages.composer, php71Packages.composer, php72Packages.composer, php56Packages.composer

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3jrxr2pdrm2ypjyg7jy7mvvckc0vsi8v-composer-1.6.5
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jrxr2pdrm2ypjyg7jy7mvvckc0vsi8v-composer-1.6.5/libexec  /nix/store/3jrxr2pdrm2ypjyg7jy7mvvckc0vsi8v-composer-1.6.5/bin
patching script interpreter paths in /nix/store/3jrxr2pdrm2ypjyg7jy7mvvckc0vsi8v-composer-1.6.5
checking for references to /build in /nix/store/3jrxr2pdrm2ypjyg7jy7mvvckc0vsi8v-composer-1.6.5...
/nix/store/1h70hasvndjdqx64lfqy58glnh5ks283-composer-1.6.5
/nix/store/1srz9flj4hpvqd6hcc3wd6k0lkf8l7db-composer-1.6.5
/nix/store/3jrxr2pdrm2ypjyg7jy7mvvckc0vsi8v-composer-1.6.5
/nix/store/dsnx3diw1sm3v5yb7y0dvss9nbb8dwx2-composer-1.6.5
```
