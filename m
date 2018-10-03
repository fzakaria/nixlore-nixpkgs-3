From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.24 -> 4.1.25
Date: Wed, 03 Oct 2018 13:17:06 +0000
Message-ID: <47755.c426633602@nixpkgs.nixlore.dev>
In-Reply-To: <47755@nixpkgs.nixlore.dev>
References: <47755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47755#issuecomment-426633602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47755&attempt_id=c9d94e0b-f377-47a2-a4ef-ee728b786f7d)

Attempted: nsd

Partial log (click to expand)
```
shrinking /nix/store/ys5xg4zcanz3dfifv6dvgrg13wfqvk2g-nsd-4.1.25/sbin/nsd
shrinking /nix/store/ys5xg4zcanz3dfifv6dvgrg13wfqvk2g-nsd-4.1.25/sbin/nsd-control
gzipping man pages under /nix/store/ys5xg4zcanz3dfifv6dvgrg13wfqvk2g-nsd-4.1.25/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ys5xg4zcanz3dfifv6dvgrg13wfqvk2g-nsd-4.1.25/sbin
patching script interpreter paths in /nix/store/ys5xg4zcanz3dfifv6dvgrg13wfqvk2g-nsd-4.1.25
/nix/store/ys5xg4zcanz3dfifv6dvgrg13wfqvk2g-nsd-4.1.25/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ys5xg4zcanz3dfifv6dvgrg13wfqvk2g-nsd-4.1.25...
moving /nix/store/ys5xg4zcanz3dfifv6dvgrg13wfqvk2g-nsd-4.1.25/sbin/* to /nix/store/ys5xg4zcanz3dfifv6dvgrg13wfqvk2g-nsd-4.1.25/bin
/nix/store/ys5xg4zcanz3dfifv6dvgrg13wfqvk2g-nsd-4.1.25
```
