From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_27: 0.27.3 -> 0.27.4
Date: Sun, 19 Aug 2018 21:04:16 +0000
Message-ID: <45200.c414155783@nixpkgs.nixlore.dev>
In-Reply-To: <45200@nixpkgs.nixlore.dev>
References: <45200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45200#issuecomment-414155783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45200&attempt_id=485f9958-eb54-443c-b883-74b04c10ea4e)

Attempted: gitAndTools.grv

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aag339233bzv9hmvdg0dp4hfjhfp9cls-grv-0.2.0-bin
shrinking /nix/store/aag339233bzv9hmvdg0dp4hfjhfp9cls-grv-0.2.0-bin/bin/grv
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aag339233bzv9hmvdg0dp4hfjhfp9cls-grv-0.2.0-bin/bin
patching script interpreter paths in /nix/store/aag339233bzv9hmvdg0dp4hfjhfp9cls-grv-0.2.0-bin
checking for references to /build in /nix/store/aag339233bzv9hmvdg0dp4hfjhfp9cls-grv-0.2.0-bin...
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
/nix/store/aag339233bzv9hmvdg0dp4hfjhfp9cls-grv-0.2.0-bin
```
