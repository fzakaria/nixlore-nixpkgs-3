From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.28.1 -> 1.28.2
Date: Wed, 28 Mar 2018 17:19:03 +0000
Message-ID: <38010.c376966138@nixpkgs.nixlore.dev>
In-Reply-To: <38010@nixpkgs.nixlore.dev>
References: <38010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38010#issuecomment-376966138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38010&attempt_id=ef98b6e1-5ed8-4fd8-9d05-354aed3d419a)

Attempted: busybox

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/csq5l3sg0vqwh5bhqbxxjdzhafxzq2bh-busybox-1.28.2
shrinking /nix/store/csq5l3sg0vqwh5bhqbxxjdzhafxzq2bh-busybox-1.28.2/bin/busybox
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/csq5l3sg0vqwh5bhqbxxjdzhafxzq2bh-busybox-1.28.2/bin  /nix/store/csq5l3sg0vqwh5bhqbxxjdzhafxzq2bh-busybox-1.28.2/sbin
patching script interpreter paths in /nix/store/csq5l3sg0vqwh5bhqbxxjdzhafxzq2bh-busybox-1.28.2
checking for references to /build in /nix/store/csq5l3sg0vqwh5bhqbxxjdzhafxzq2bh-busybox-1.28.2...
moving /nix/store/csq5l3sg0vqwh5bhqbxxjdzhafxzq2bh-busybox-1.28.2/sbin/* to /nix/store/csq5l3sg0vqwh5bhqbxxjdzhafxzq2bh-busybox-1.28.2/bin
/nix/store/csq5l3sg0vqwh5bhqbxxjdzhafxzq2bh-busybox-1.28.2
```
