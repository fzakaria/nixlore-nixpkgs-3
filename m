From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: 1.28.3 -> 1.28.4, fix fsck exit code
Date: Thu, 24 May 2018 14:18:23 +0000
Message-ID: <41024.c391731935@nixpkgs.nixlore.dev>
In-Reply-To: <41024@nixpkgs.nixlore.dev>
References: <41024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41024#issuecomment-391731935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41024&attempt_id=da40434e-cf4a-44b0-aef1-36446120e0a8)

Attempted: busybox

Partial log (click to expand)
```
--------------------------------------------------

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zdysm9d6psncg59hibn6g1giydfnifam-busybox-1.28.4
shrinking /nix/store/zdysm9d6psncg59hibn6g1giydfnifam-busybox-1.28.4/bin/busybox
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zdysm9d6psncg59hibn6g1giydfnifam-busybox-1.28.4/bin  /nix/store/zdysm9d6psncg59hibn6g1giydfnifam-busybox-1.28.4/sbin
patching script interpreter paths in /nix/store/zdysm9d6psncg59hibn6g1giydfnifam-busybox-1.28.4
checking for references to /build in /nix/store/zdysm9d6psncg59hibn6g1giydfnifam-busybox-1.28.4...
moving /nix/store/zdysm9d6psncg59hibn6g1giydfnifam-busybox-1.28.4/sbin/* to /nix/store/zdysm9d6psncg59hibn6g1giydfnifam-busybox-1.28.4/bin
```
