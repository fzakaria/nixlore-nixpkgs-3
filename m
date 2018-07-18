From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool-ck: 0.4.11 -> 0.4.13
Date: Wed, 18 Jul 2018 22:28:18 +0000
Message-ID: <43772.c406094021@nixpkgs.nixlore.dev>
In-Reply-To: <43772@nixpkgs.nixlore.dev>
References: <43772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43772#issuecomment-406094021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43772&attempt_id=f42d6244-55cb-42fe-b7f5-8f90c84af6e1)

Attempted: esptool-ck

Partial log (click to expand)
```
|| -strip esptool
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kvflbakb4sw78g22y4s5g54j7hh3jl4d-esptool-ck-0.4.13
shrinking /nix/store/kvflbakb4sw78g22y4s5g54j7hh3jl4d-esptool-ck-0.4.13/bin/esptool
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kvflbakb4sw78g22y4s5g54j7hh3jl4d-esptool-ck-0.4.13/bin
patching script interpreter paths in /nix/store/kvflbakb4sw78g22y4s5g54j7hh3jl4d-esptool-ck-0.4.13
checking for references to /build in /nix/store/kvflbakb4sw78g22y4s5g54j7hh3jl4d-esptool-ck-0.4.13...
/nix/store/kvflbakb4sw78g22y4s5g54j7hh3jl4d-esptool-ck-0.4.13
```
