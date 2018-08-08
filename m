From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdp: 1.0.12 -> 1.0.13
Date: Wed, 08 Aug 2018 19:46:43 +0000
Message-ID: <44747.c411529301@nixpkgs.nixlore.dev>
In-Reply-To: <44747@nixpkgs.nixlore.dev>
References: <44747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44747#issuecomment-411529301
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44747&attempt_id=8ffc7bf8-0d4d-4c52-8e1e-3604466db0a7)

Attempted: mdp

Partial log (click to expand)
```
install -d /nix/store/6a8g3qisc9gy3c4w153vgahj1i2isfqp-mdp-1.0.13/bin
install -m 755 mdp /nix/store/6a8g3qisc9gy3c4w153vgahj1i2isfqp-mdp-1.0.13/bin/mdp
install -d /nix/store/6a8g3qisc9gy3c4w153vgahj1i2isfqp-mdp-1.0.13/share/man/man1
install -m 644 mdp.1 /nix/store/6a8g3qisc9gy3c4w153vgahj1i2isfqp-mdp-1.0.13/share/man/man1/mdp.1
post-installation fixup
gzipping man pages under /nix/store/6a8g3qisc9gy3c4w153vgahj1i2isfqp-mdp-1.0.13/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6a8g3qisc9gy3c4w153vgahj1i2isfqp-mdp-1.0.13/bin
patching script interpreter paths in /nix/store/6a8g3qisc9gy3c4w153vgahj1i2isfqp-mdp-1.0.13
/nix/store/6a8g3qisc9gy3c4w153vgahj1i2isfqp-mdp-1.0.13
```
