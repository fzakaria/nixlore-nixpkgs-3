From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.43.8 -> 1.43.9
Date: Mon, 26 Feb 2018 05:44:37 +0000
Message-ID: <35624.c368396368@nixpkgs.nixlore.dev>
In-Reply-To: <35624@nixpkgs.nixlore.dev>
References: <35624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35624#issuecomment-368396368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35624&attempt_id=7c2dcb35-ece5-4c1f-bd5b-8984f0010847)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dklqhvky3mm94kqv95mfd3w4pk00wrh3-e2fsprogs-1.43.9-man
gzipping man pages under /nix/store/dklqhvky3mm94kqv95mfd3w4pk00wrh3-e2fsprogs-1.43.9-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/dklqhvky3mm94kqv95mfd3w4pk00wrh3-e2fsprogs-1.43.9-man
checking for references to /build in /nix/store/dklqhvky3mm94kqv95mfd3w4pk00wrh3-e2fsprogs-1.43.9-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/zm99ifrjv3w1vs63vglv1g66y6g3pw46-e2fsprogs-1.43.9-info
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/zm99ifrjv3w1vs63vglv1g66y6g3pw46-e2fsprogs-1.43.9-info
checking for references to /build in /nix/store/zm99ifrjv3w1vs63vglv1g66y6g3pw46-e2fsprogs-1.43.9-info...
/nix/store/vk44fm3fidkf655s9cz7vd0lx4rl59qi-e2fsprogs-1.43.9-bin
```
