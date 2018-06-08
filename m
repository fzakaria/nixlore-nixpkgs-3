From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] udisks 2.1.6 -> 2.7.6
Date: Fri, 08 Jun 2018 22:33:46 +0000
Message-ID: <41723.c395910061@nixpkgs.nixlore.dev>
In-Reply-To: <41723@nixpkgs.nixlore.dev>
References: <41723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41723#issuecomment-395910061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41723&attempt_id=68bb6ea0-8c20-4b9d-b7c2-d2e97f851ea6)

Attempted: libblockdev, libbytesize, libndctl, udisks2, volume_key

Partial log (click to expand)
```
checking for references to /build in /nix/store/wp97r9m38dvgrvyhh6yjb1ilhphvarbp-udisks-2.7.6-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/rhjbbdn2w6v30km280zsc4zjb474ab8i-udisks-2.7.6-dev
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rhjbbdn2w6v30km280zsc4zjb474ab8i-udisks-2.7.6-dev/lib
patching script interpreter paths in /nix/store/rhjbbdn2w6v30km280zsc4zjb474ab8i-udisks-2.7.6-dev
checking for references to /build in /nix/store/rhjbbdn2w6v30km280zsc4zjb474ab8i-udisks-2.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/0cmylyi0mrh1vq54ihc5r2spb9khhy6w-udisks-2.7.6-devdoc
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0cmylyi0mrh1vq54ihc5r2spb9khhy6w-udisks-2.7.6-devdoc
checking for references to /build in /nix/store/0cmylyi0mrh1vq54ihc5r2spb9khhy6w-udisks-2.7.6-devdoc...
```
