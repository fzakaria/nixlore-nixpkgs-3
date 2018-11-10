From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 3.0.8 -> 3.0.9
Date: Sat, 10 Nov 2018 01:04:20 +0000
Message-ID: <50097.c437542430@nixpkgs.nixlore.dev>
In-Reply-To: <50097@nixpkgs.nixlore.dev>
References: <50097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50097#issuecomment-437542430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50097&attempt_id=b01a6299-3f59-493a-882a-de11178a8dbd)

Attempted: gnu-efi

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4v85fk7al3sb0mbp02l2i02sfm7mv7s5-gnu-efi-3.0.9
shrinking /nix/store/4v85fk7al3sb0mbp02l2i02sfm7mv7s5-gnu-efi-3.0.9/lib/crt0-efi-x86_64.o
wrong ELF type
strip is /nix/store/xzn29jrdk6czmx5qai15v6hwsrxviw4c-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4v85fk7al3sb0mbp02l2i02sfm7mv7s5-gnu-efi-3.0.9/lib
patching script interpreter paths in /nix/store/4v85fk7al3sb0mbp02l2i02sfm7mv7s5-gnu-efi-3.0.9
checking for references to /build in /nix/store/4v85fk7al3sb0mbp02l2i02sfm7mv7s5-gnu-efi-3.0.9...
wrong ELF type
/nix/store/4v85fk7al3sb0mbp02l2i02sfm7mv7s5-gnu-efi-3.0.9
```
