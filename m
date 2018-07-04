From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxt-app: 1.27 -> 1.28
Date: Wed, 04 Jul 2018 04:02:57 +0000
Message-ID: <42974.c402356773@nixpkgs.nixlore.dev>
In-Reply-To: <42974@nixpkgs.nixlore.dev>
References: <42974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42974#issuecomment-402356773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42974&attempt_id=31b54ebc-fa0f-400f-816c-c72e1ca2a656)

Attempted: mxt-app

Partial log (click to expand)
```
  /nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash ./libtool   --mode=install /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/install -c mxt-app '/nix/store/1769xizqkbd8dd6llqy02rldci3pwijk-mxt-app-1.28/bin'
libtool: install: /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/install -c mxt-app /nix/store/1769xizqkbd8dd6llqy02rldci3pwijk-mxt-app-1.28/bin/mxt-app
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1769xizqkbd8dd6llqy02rldci3pwijk-mxt-app-1.28
shrinking /nix/store/1769xizqkbd8dd6llqy02rldci3pwijk-mxt-app-1.28/bin/mxt-app
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1769xizqkbd8dd6llqy02rldci3pwijk-mxt-app-1.28/bin
patching script interpreter paths in /nix/store/1769xizqkbd8dd6llqy02rldci3pwijk-mxt-app-1.28
checking for references to /build in /nix/store/1769xizqkbd8dd6llqy02rldci3pwijk-mxt-app-1.28...
/nix/store/1769xizqkbd8dd6llqy02rldci3pwijk-mxt-app-1.28
```
