From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cl: 1.2.3 -> 1.2.4
Date: Wed, 03 Oct 2018 20:39:17 +0000
Message-ID: <47802.c426793543@nixpkgs.nixlore.dev>
In-Reply-To: <47802@nixpkgs.nixlore.dev>
References: <47802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47802#issuecomment-426793543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47802&attempt_id=20c2c7aa-fb4a-45f2-be3e-960e8e901ba1)

Attempted: cl

Partial log (click to expand)
```
shrinking /nix/store/kg8m8kxkjlifvvf4idr2598p44gmpdxy-cl-1.2.4/lib/erlang/lib/cl-1.2.4/c_src/cl_hash.o
wrong ELF type
shrinking /nix/store/kg8m8kxkjlifvvf4idr2598p44gmpdxy-cl-1.2.4/lib/erlang/lib/cl-1.2.4/priv/cl_nif.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kg8m8kxkjlifvvf4idr2598p44gmpdxy-cl-1.2.4/lib
patching script interpreter paths in /nix/store/kg8m8kxkjlifvvf4idr2598p44gmpdxy-cl-1.2.4
checking for references to /build in /nix/store/kg8m8kxkjlifvvf4idr2598p44gmpdxy-cl-1.2.4...
wrong ELF type
wrong ELF type
/nix/store/kg8m8kxkjlifvvf4idr2598p44gmpdxy-cl-1.2.4
```
