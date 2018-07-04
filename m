From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.12 -> 0.19.0
Date: Wed, 04 Jul 2018 05:43:02 +0000
Message-ID: <42988.c402369431@nixpkgs.nixlore.dev>
In-Reply-To: <42988@nixpkgs.nixlore.dev>
References: <42988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42988#issuecomment-402369431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42988&attempt_id=c690f8f1-b28f-47c4-bec6-9c7edca65f81)

Attempted: libraw

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/aw0yi5m12aymbx97082sq2zq8p1f6c8h-libraw-0.19.0-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aw0yi5m12aymbx97082sq2zq8p1f6c8h-libraw-0.19.0-dev/lib
patching script interpreter paths in /nix/store/aw0yi5m12aymbx97082sq2zq8p1f6c8h-libraw-0.19.0-dev
checking for references to /build in /nix/store/aw0yi5m12aymbx97082sq2zq8p1f6c8h-libraw-0.19.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/3j7frdy10kf0l46xsgahxq37y4lgc32i-libraw-0.19.0-doc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3j7frdy10kf0l46xsgahxq37y4lgc32i-libraw-0.19.0-doc
checking for references to /build in /nix/store/3j7frdy10kf0l46xsgahxq37y4lgc32i-libraw-0.19.0-doc...
/nix/store/c152az463594l2si39h4assahzv5wv6r-libraw-0.19.0
```
