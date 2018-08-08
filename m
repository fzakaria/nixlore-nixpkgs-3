From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbredir: 0.7.1 -> 0.8.0
Date: Wed, 08 Aug 2018 22:04:24 +0000
Message-ID: <44670.c411567877@nixpkgs.nixlore.dev>
In-Reply-To: <44670@nixpkgs.nixlore.dev>
References: <44670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44670#issuecomment-411567877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44670&attempt_id=05ab1d0b-840b-47fb-b29f-eb51f58ba36b)

Attempted: spice-gtk

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p8mmhxrhsb9c1k9ymcww4ik92sfvmg0z-spice-gtk-0.34/lib  /nix/store/p8mmhxrhsb9c1k9ymcww4ik92sfvmg0z-spice-gtk-0.34/bin
patching script interpreter paths in /nix/store/p8mmhxrhsb9c1k9ymcww4ik92sfvmg0z-spice-gtk-0.34
checking for references to /build in /nix/store/p8mmhxrhsb9c1k9ymcww4ik92sfvmg0z-spice-gtk-0.34...
shrinking RPATHs of ELF executables and libraries in /nix/store/k3g3n2sqnvd5w58ss6qfmrwp2l6iaqik-spice-gtk-0.34-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k3g3n2sqnvd5w58ss6qfmrwp2l6iaqik-spice-gtk-0.34-dev/lib
patching script interpreter paths in /nix/store/k3g3n2sqnvd5w58ss6qfmrwp2l6iaqik-spice-gtk-0.34-dev
checking for references to /build in /nix/store/k3g3n2sqnvd5w58ss6qfmrwp2l6iaqik-spice-gtk-0.34-dev...
/nix/store/p8mmhxrhsb9c1k9ymcww4ik92sfvmg0z-spice-gtk-0.34
```
