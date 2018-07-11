From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.reprex: fix build
Date: Wed, 11 Jul 2018 14:30:35 +0000
Message-ID: <43360.c404190560@nixpkgs.nixlore.dev>
In-Reply-To: <43360@nixpkgs.nixlore.dev>
References: <43360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43360#issuecomment-404190560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43360&attempt_id=1daa8282-57e3-48e4-8dd5-3d154463ab53)

Attempted: rPackages.reprex

Partial log (click to expand)
```
** building package indices
** installing vignettes
** testing if installed package can be loaded
* DONE (reprex)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gy5381ly01kkprgcv7l15q7h0k61qbc3-r-reprex-0.2.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gy5381ly01kkprgcv7l15q7h0k61qbc3-r-reprex-0.2.0
checking for references to /tmp/nix-build-r-reprex-0.2.0.drv-0 in /nix/store/gy5381ly01kkprgcv7l15q7h0k61qbc3-r-reprex-0.2.0...
/nix/store/gy5381ly01kkprgcv7l15q7h0k61qbc3-r-reprex-0.2.0
```
