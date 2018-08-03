From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-offline: 1.3 -> 1.8.1
Date: Fri, 03 Aug 2018 17:28:42 +0000
Message-ID: <44417.c410322601@nixpkgs.nixlore.dev>
In-Reply-To: <44417@nixpkgs.nixlore.dev>
References: <44417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44417#issuecomment-410322601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44417&attempt_id=36a37efc-09e5-465f-9305-23dedb1063d1)

Attempted: apt-offline

Partial log (click to expand)
```
Successfully installed apt-offline-1.8.1
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i2dab5c33zvndz9dxm4696qkqrfdba94-apt-offline-1.8.1
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i2dab5c33zvndz9dxm4696qkqrfdba94-apt-offline-1.8.1/lib  /nix/store/i2dab5c33zvndz9dxm4696qkqrfdba94-apt-offline-1.8.1/bin
patching script interpreter paths in /nix/store/i2dab5c33zvndz9dxm4696qkqrfdba94-apt-offline-1.8.1
checking for references to /build in /nix/store/i2dab5c33zvndz9dxm4696qkqrfdba94-apt-offline-1.8.1...
wrapping `/nix/store/i2dab5c33zvndz9dxm4696qkqrfdba94-apt-offline-1.8.1/bin/apt-offline'...
/nix/store/i2dab5c33zvndz9dxm4696qkqrfdba94-apt-offline-1.8.1
```
