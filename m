From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xaw3d: 1.6.2 -> 1.6.3
Date: Sat, 23 Jun 2018 11:15:28 +0000
Message-ID: <42417.c399667119@nixpkgs.nixlore.dev>
In-Reply-To: <42417@nixpkgs.nixlore.dev>
References: <42417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42417#issuecomment-399667119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42417&attempt_id=9f4b33da-5c38-4e47-8265-0f390c89bc94)

Attempted: Xaw3d

Partial log (click to expand)
```
 /nix/store/n7qp8pffvcb5ff52l2nrc3g2wvxfrk75-coreutils-8.29/bin/install -c -m 644 xaw3d.pc '/nix/store/p7q0v9qpcijqpb6qq0zpw1aqxfxirb4n-Xaw3d-1.6.3/lib/pkgconfig'
make[2]: Leaving directory '/build/libXaw3d-1.6.3'
make[1]: Leaving directory '/build/libXaw3d-1.6.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p7q0v9qpcijqpb6qq0zpw1aqxfxirb4n-Xaw3d-1.6.3
shrinking /nix/store/p7q0v9qpcijqpb6qq0zpw1aqxfxirb4n-Xaw3d-1.6.3/lib/libXaw3d.so.8.0.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7q0v9qpcijqpb6qq0zpw1aqxfxirb4n-Xaw3d-1.6.3/lib
patching script interpreter paths in /nix/store/p7q0v9qpcijqpb6qq0zpw1aqxfxirb4n-Xaw3d-1.6.3
checking for references to /build in /nix/store/p7q0v9qpcijqpb6qq0zpw1aqxfxirb4n-Xaw3d-1.6.3...
```
