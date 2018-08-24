From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtensorflow: 1.9.0 -> 1.10.0
Date: Fri, 24 Aug 2018 23:04:27 +0000
Message-ID: <45564.c415904403@nixpkgs.nixlore.dev>
In-Reply-To: <45564@nixpkgs.nixlore.dev>
References: <45564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45564#issuecomment-415904403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45564&attempt_id=259c91a5-ebf5-4faa-b1ac-ce4af637e0c2)

Attempted: haskell.packages.ghc822.tensorflow

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v4qw47cx6729pnbjakxbwrsh8b08ajmw-tensorflow-0.2.0.0/lib
patching script interpreter paths in /nix/store/v4qw47cx6729pnbjakxbwrsh8b08ajmw-tensorflow-0.2.0.0
checking for references to /build in /nix/store/v4qw47cx6729pnbjakxbwrsh8b08ajmw-tensorflow-0.2.0.0...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/vgzd4ix4wggq3hwcf4f1zchpa71x8742-tensorflow-0.2.0.0-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vgzd4ix4wggq3hwcf4f1zchpa71x8742-tensorflow-0.2.0.0-doc
checking for references to /build in /nix/store/vgzd4ix4wggq3hwcf4f1zchpa71x8742-tensorflow-0.2.0.0-doc...
/nix/store/v4qw47cx6729pnbjakxbwrsh8b08ajmw-tensorflow-0.2.0.0
```
