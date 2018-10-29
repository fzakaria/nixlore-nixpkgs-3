From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quaternion: 0.0.9.2 -> 0.0.9.3
Date: Mon, 29 Oct 2018 11:19:20 +0000
Message-ID: <49318.c433874471@nixpkgs.nixlore.dev>
In-Reply-To: <49318@nixpkgs.nixlore.dev>
References: <49318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49318#issuecomment-433874471
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49318&attempt_id=799b84c7-f81f-4a79-83c7-a7ad93d3952f)

Attempted: quaternion

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nmg0nhg7lh7n1bk2w2gyhbighfyf82y8-quaternion-0.0.9.3
shrinking /nix/store/nmg0nhg7lh7n1bk2w2gyhbighfyf82y8-quaternion-0.0.9.3/bin/quaternion
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmg0nhg7lh7n1bk2w2gyhbighfyf82y8-quaternion-0.0.9.3/bin
patching script interpreter paths in /nix/store/nmg0nhg7lh7n1bk2w2gyhbighfyf82y8-quaternion-0.0.9.3
checking for references to /build in /nix/store/nmg0nhg7lh7n1bk2w2gyhbighfyf82y8-quaternion-0.0.9.3...
postPatchMkspecs
postPatchMkspecs
/nix/store/nmg0nhg7lh7n1bk2w2gyhbighfyf82y8-quaternion-0.0.9.3
```
