From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Sat, 19 May 2018 21:47:42 +0000
Message-ID: <40575.c390434863@nixpkgs.nixlore.dev>
In-Reply-To: <40575@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#issuecomment-390434863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40575&attempt_id=757ae99d-6e43-4fae-80bb-c2fc48f0be3f)

Attempted: cargo-update

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bvc0ss205j0r8ylxjwigqzcvrwnma00m-cargo-update-1.5.2
shrinking /nix/store/bvc0ss205j0r8ylxjwigqzcvrwnma00m-cargo-update-1.5.2/lib/cargo-update/build_script_build
shrinking /nix/store/bvc0ss205j0r8ylxjwigqzcvrwnma00m-cargo-update-1.5.2/bin/cargo-install-update
shrinking /nix/store/bvc0ss205j0r8ylxjwigqzcvrwnma00m-cargo-update-1.5.2/bin/cargo-install-update-config
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bvc0ss205j0r8ylxjwigqzcvrwnma00m-cargo-update-1.5.2/lib  /nix/store/bvc0ss205j0r8ylxjwigqzcvrwnma00m-cargo-update-1.5.2/bin
patching script interpreter paths in /nix/store/bvc0ss205j0r8ylxjwigqzcvrwnma00m-cargo-update-1.5.2
checking for references to /build in /nix/store/bvc0ss205j0r8ylxjwigqzcvrwnma00m-cargo-update-1.5.2...
/nix/store/bvc0ss205j0r8ylxjwigqzcvrwnma00m-cargo-update-1.5.2
```
