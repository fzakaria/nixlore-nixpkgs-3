From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sidplayfp: 1.4.3 -> 1.4.4
Date: Sat, 21 Jul 2018 17:37:44 +0000
Message-ID: <43908.c406811908@nixpkgs.nixlore.dev>
In-Reply-To: <43908@nixpkgs.nixlore.dev>
References: <43908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43908#issuecomment-406811908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43908&attempt_id=05a0d13f-a32b-49b7-a5a8-b9420e96685b)

Attempted: sidplayfp

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d2dlni8nxv41xr0h12ff380b47zr761z-sidplayfp-1.4.4
shrinking /nix/store/d2dlni8nxv41xr0h12ff380b47zr761z-sidplayfp-1.4.4/bin/stilview
shrinking /nix/store/d2dlni8nxv41xr0h12ff380b47zr761z-sidplayfp-1.4.4/bin/sidplayfp
gzipping man pages under /nix/store/d2dlni8nxv41xr0h12ff380b47zr761z-sidplayfp-1.4.4/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d2dlni8nxv41xr0h12ff380b47zr761z-sidplayfp-1.4.4/bin
patching script interpreter paths in /nix/store/d2dlni8nxv41xr0h12ff380b47zr761z-sidplayfp-1.4.4
checking for references to /build in /nix/store/d2dlni8nxv41xr0h12ff380b47zr761z-sidplayfp-1.4.4...
/nix/store/d2dlni8nxv41xr0h12ff380b47zr761z-sidplayfp-1.4.4
```
