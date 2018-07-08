From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtox: 1.15.0 -> 1.16.1
Date: Sun, 08 Jul 2018 13:12:35 +0000
Message-ID: <43220.c403286919@nixpkgs.nixlore.dev>
In-Reply-To: <43220@nixpkgs.nixlore.dev>
References: <43220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43220#issuecomment-403286919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43220&attempt_id=77c43172-44d8-412b-a078-697639746030)

Attempted: libtoxcore, qtox

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kflyd5jydg72i9qydxyb9p2hyyila50z-qtox-1.16.1
shrinking /nix/store/kflyd5jydg72i9qydxyb9p2hyyila50z-qtox-1.16.1/bin/qtox
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kflyd5jydg72i9qydxyb9p2hyyila50z-qtox-1.16.1/bin 
patching script interpreter paths in /nix/store/kflyd5jydg72i9qydxyb9p2hyyila50z-qtox-1.16.1
checking for references to /tmp/nix-build-qtox-1.16.1.drv-0 in /nix/store/kflyd5jydg72i9qydxyb9p2hyyila50z-qtox-1.16.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/12kw2jvaclcd9mq78md4qmd1yzwg4bi7-libtoxcore-0.2.3
/nix/store/kflyd5jydg72i9qydxyb9p2hyyila50z-qtox-1.16.1
```
