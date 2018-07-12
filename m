From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libqmatrixclient: 0.2.1 -> 0.3.0.2; quaternion: 0.0.9 -> 0.0.9.2
Date: Thu, 12 Jul 2018 18:05:22 +0000
Message-ID: <43424.c404599858@nixpkgs.nixlore.dev>
In-Reply-To: <43424@nixpkgs.nixlore.dev>
References: <43424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43424#issuecomment-404599858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43424&attempt_id=44f4e687-29b3-4f0c-999f-2eca6f86611f)

Attempted: quaternion

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7dm2agfqv9mi4zpjv1zbjswps6l0y4c4-quaternion-0.0.9.2
shrinking /nix/store/7dm2agfqv9mi4zpjv1zbjswps6l0y4c4-quaternion-0.0.9.2/bin/qmc-example
shrinking /nix/store/7dm2agfqv9mi4zpjv1zbjswps6l0y4c4-quaternion-0.0.9.2/bin/quaternion
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7dm2agfqv9mi4zpjv1zbjswps6l0y4c4-quaternion-0.0.9.2/lib  /nix/store/7dm2agfqv9mi4zpjv1zbjswps6l0y4c4-quaternion-0.0.9.2/bin 
patching script interpreter paths in /nix/store/7dm2agfqv9mi4zpjv1zbjswps6l0y4c4-quaternion-0.0.9.2
checking for references to /tmp/nix-build-quaternion-0.0.9.2.drv-0 in /nix/store/7dm2agfqv9mi4zpjv1zbjswps6l0y4c4-quaternion-0.0.9.2...
postPatchMkspecs
postPatchMkspecs
```
