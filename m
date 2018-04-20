From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.37 -> 2.38
Date: Fri, 20 Apr 2018 18:40:54 +0000
Message-ID: <39273.c383186521@nixpkgs.nixlore.dev>
In-Reply-To: <39273@nixpkgs.nixlore.dev>
References: <39273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39273#issuecomment-383186521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39273&attempt_id=565b045f-a0df-44ac-ad32-7f637415b980)

Attempted: chromedriver

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n9max0rxafa3ggx88davhhnxl71db92z-chromedriver-2.38
shrinking /nix/store/n9max0rxafa3ggx88davhhnxl71db92z-chromedriver-2.38/bin/.chromedriver-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n9max0rxafa3ggx88davhhnxl71db92z-chromedriver-2.38/bin
patching script interpreter paths in /nix/store/n9max0rxafa3ggx88davhhnxl71db92z-chromedriver-2.38
checking for references to /build in /nix/store/n9max0rxafa3ggx88davhhnxl71db92z-chromedriver-2.38...
/nix/store/n9max0rxafa3ggx88davhhnxl71db92z-chromedriver-2.38
```
