From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 13.0.6 -> 14.0.1
Date: Wed, 03 Oct 2018 12:51:19 +0000
Message-ID: <47749.c426625798@nixpkgs.nixlore.dev>
In-Reply-To: <47749@nixpkgs.nixlore.dev>
References: <47749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47749#issuecomment-426625798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47749&attempt_id=e76ccc57-358b-46eb-a4da-620ccc6e2c37)

Attempted: nextcloud

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/10x852s9qrlx94czgmd9sd3k2vmxixq7-nextcloud-14.0.1
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/10x852s9qrlx94czgmd9sd3k2vmxixq7-nextcloud-14.0.1/lib
patching script interpreter paths in /nix/store/10x852s9qrlx94czgmd9sd3k2vmxixq7-nextcloud-14.0.1
checking for references to /build in /nix/store/10x852s9qrlx94czgmd9sd3k2vmxixq7-nextcloud-14.0.1...
/nix/store/10x852s9qrlx94czgmd9sd3k2vmxixq7-nextcloud-14.0.1
```
