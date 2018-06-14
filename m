From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.3.2 -> 3.4.0
Date: Thu, 14 Jun 2018 14:35:41 +0000
Message-ID: <42011.c397318385@nixpkgs.nixlore.dev>
In-Reply-To: <42011@nixpkgs.nixlore.dev>
References: <42011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42011#issuecomment-397318385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42011&attempt_id=5bf42727-a105-488f-80fb-a8b245d3a70e)

Attempted: gzdoom

Partial log (click to expand)
```
/build/source/build/gzdoom.pk3 contains 625 files (updated 625)
[100%] Built target gzdoom_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/23ifjkykvchq0m95midq5cnkrri25wwj-gzdoom-3.4.0
shrinking /nix/store/23ifjkykvchq0m95midq5cnkrri25wwj-gzdoom-3.4.0/lib/gzdoom/gzdoom
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/23ifjkykvchq0m95midq5cnkrri25wwj-gzdoom-3.4.0/lib  /nix/store/23ifjkykvchq0m95midq5cnkrri25wwj-gzdoom-3.4.0/bin
patching script interpreter paths in /nix/store/23ifjkykvchq0m95midq5cnkrri25wwj-gzdoom-3.4.0
checking for references to /build in /nix/store/23ifjkykvchq0m95midq5cnkrri25wwj-gzdoom-3.4.0...
```
