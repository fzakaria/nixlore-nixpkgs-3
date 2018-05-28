From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgdiplus: fix build
Date: Mon, 28 May 2018 21:11:40 +0000
Message-ID: <41187.c392604032@nixpkgs.nixlore.dev>
In-Reply-To: <41187@nixpkgs.nixlore.dev>
References: <41187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41187#issuecomment-392604032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41187&attempt_id=35394412-4f9b-4fc8-abc1-d563deae34ae)

Attempted: libgdiplus

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libgdiplus-2.10.9'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0vam0fg286lx4379dz67ni7hd269360q-libgdiplus-2.10.9
shrinking /nix/store/0vam0fg286lx4379dz67ni7hd269360q-libgdiplus-2.10.9/lib/libgdiplus.so.0.0.0
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0vam0fg286lx4379dz67ni7hd269360q-libgdiplus-2.10.9/lib
patching script interpreter paths in /nix/store/0vam0fg286lx4379dz67ni7hd269360q-libgdiplus-2.10.9
checking for references to /build in /nix/store/0vam0fg286lx4379dz67ni7hd269360q-libgdiplus-2.10.9...
/nix/store/0vam0fg286lx4379dz67ni7hd269360q-libgdiplus-2.10.9
```
