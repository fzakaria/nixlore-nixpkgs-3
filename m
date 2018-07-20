From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvish: 0.11 -> 0.12
Date: Fri, 20 Jul 2018 19:54:21 +0000
Message-ID: <43861.c406709897@nixpkgs.nixlore.dev>
In-Reply-To: <43861@nixpkgs.nixlore.dev>
References: <43861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43861#issuecomment-406709897
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43861&attempt_id=99cbe21c-bc08-4f10-abd7-7fdd209b388a)

Attempted: elvish

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zsr489nksjqmhx245pcy07gqlkj3g2b0-elvish-0.12-bin
shrinking /nix/store/zsr489nksjqmhx245pcy07gqlkj3g2b0-elvish-0.12-bin/bin/elvish
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zsr489nksjqmhx245pcy07gqlkj3g2b0-elvish-0.12-bin/bin
patching script interpreter paths in /nix/store/zsr489nksjqmhx245pcy07gqlkj3g2b0-elvish-0.12-bin
checking for references to /build in /nix/store/zsr489nksjqmhx245pcy07gqlkj3g2b0-elvish-0.12-bin...
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
/nix/store/zsr489nksjqmhx245pcy07gqlkj3g2b0-elvish-0.12-bin
```
