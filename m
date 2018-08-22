From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromedriver: 2.40 -> 2.41
Date: Wed, 22 Aug 2018 10:30:34 +0000
Message-ID: <44793.c414987491@nixpkgs.nixlore.dev>
In-Reply-To: <44793@nixpkgs.nixlore.dev>
References: <44793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44793#issuecomment-414987491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44793&attempt_id=22634cd0-0a41-44f9-a5f8-58777518d443)

Attempted: chromedriver

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d0hylhw4y1rfs3a3v3ckqr6nzbyb6ar3-chromedriver-2.41
shrinking /nix/store/d0hylhw4y1rfs3a3v3ckqr6nzbyb6ar3-chromedriver-2.41/bin/.chromedriver-wrapped
/nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip is /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip
stripping (with command /nix/store/vp40my263xk32f07788srrgl59rycsna-binutils-2.30/bin/strip and flags -S) in /nix/store/d0hylhw4y1rfs3a3v3ckqr6nzbyb6ar3-chromedriver-2.41/bin
patching script interpreter paths in /nix/store/d0hylhw4y1rfs3a3v3ckqr6nzbyb6ar3-chromedriver-2.41
checking for references to /build in /nix/store/d0hylhw4y1rfs3a3v3ckqr6nzbyb6ar3-chromedriver-2.41...
/nix/store/d0hylhw4y1rfs3a3v3ckqr6nzbyb6ar3-chromedriver-2.41
```
