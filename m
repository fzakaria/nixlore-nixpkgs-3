From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity: 1.10.7 -> 1.10.8
Date: Fri, 29 Jun 2018 10:30:22 +0000
Message-ID: <42760.c401316138@nixpkgs.nixlore.dev>
In-Reply-To: <42760@nixpkgs.nixlore.dev>
References: <42760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42760#issuecomment-401316138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42760&attempt_id=82dd2e78-7850-4784-971e-fac328ef5dd9)

Attempted: parity

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c7ps383kryd51k409wgiv8y6khvh6w0i-parity-1.10.8
shrinking /nix/store/c7ps383kryd51k409wgiv8y6khvh6w0i-parity-1.10.8/bin/parity
shrinking /nix/store/c7ps383kryd51k409wgiv8y6khvh6w0i-parity-1.10.8/bin/librlp_derive.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c7ps383kryd51k409wgiv8y6khvh6w0i-parity-1.10.8/bin
patching script interpreter paths in /nix/store/c7ps383kryd51k409wgiv8y6khvh6w0i-parity-1.10.8
checking for references to /build in /nix/store/c7ps383kryd51k409wgiv8y6khvh6w0i-parity-1.10.8...
/nix/store/c7ps383kryd51k409wgiv8y6khvh6w0i-parity-1.10.8
```
