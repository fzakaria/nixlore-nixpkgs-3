From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-protocol: 0.12.13 -> 0.12.14
Date: Thu, 14 Jun 2018 04:45:40 +0000
Message-ID: <41962.c397168926@nixpkgs.nixlore.dev>
In-Reply-To: <41962@nixpkgs.nixlore.dev>
References: <41962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41962#issuecomment-397168926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41962&attempt_id=46af8b9f-e119-4a4f-8f69-a687f8cf9a14)

Attempted: spice-protocol

Partial log (click to expand)
```
make[2]: Leaving directory '/build/spice-protocol-0.12.14'
make[1]: Leaving directory '/build/spice-protocol-0.12.14'
'/nix/store/3jsj0vrr4k7q54pps5qi0gm2fxdn4kpb-spice-protocol-0.12.14/lib/pkgconfig' -> '../share/pkgconfig'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3jsj0vrr4k7q54pps5qi0gm2fxdn4kpb-spice-protocol-0.12.14
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3jsj0vrr4k7q54pps5qi0gm2fxdn4kpb-spice-protocol-0.12.14/lib
patching script interpreter paths in /nix/store/3jsj0vrr4k7q54pps5qi0gm2fxdn4kpb-spice-protocol-0.12.14
checking for references to /build in /nix/store/3jsj0vrr4k7q54pps5qi0gm2fxdn4kpb-spice-protocol-0.12.14...
/nix/store/3jsj0vrr4k7q54pps5qi0gm2fxdn4kpb-spice-protocol-0.12.14
```
