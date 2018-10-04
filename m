From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.matchbox: init at 0.2.2
Date: Thu, 04 Oct 2018 12:08:21 +0000
Message-ID: <47863.c426994143@nixpkgs.nixlore.dev>
In-Reply-To: <47863@nixpkgs.nixlore.dev>
References: <47863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47863#issuecomment-426994143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47863&attempt_id=3d2c533c-b6ad-4299-bc65-b63e5b5ecc29)

Attempted: terraform-providers.matchbox

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2h9pzcw9szrqs98l6fr0cmg5kqca5lg0-terraform-provider-matchbox-0.2.2-bin
shrinking /nix/store/2h9pzcw9szrqs98l6fr0cmg5kqca5lg0-terraform-provider-matchbox-0.2.2-bin/bin/terraform-provider-matchbox_v0.2.2
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2h9pzcw9szrqs98l6fr0cmg5kqca5lg0-terraform-provider-matchbox-0.2.2-bin/bin
patching script interpreter paths in /nix/store/2h9pzcw9szrqs98l6fr0cmg5kqca5lg0-terraform-provider-matchbox-0.2.2-bin
checking for references to /build in /nix/store/2h9pzcw9szrqs98l6fr0cmg5kqca5lg0-terraform-provider-matchbox-0.2.2-bin...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/2h9pzcw9szrqs98l6fr0cmg5kqca5lg0-terraform-provider-matchbox-0.2.2-bin
```
