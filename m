From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bamf: init
Date: Wed, 11 Jul 2018 17:05:43 +0000
Message-ID: <43370.c404242669@nixpkgs.nixlore.dev>
In-Reply-To: <43370@nixpkgs.nixlore.dev>
References: <43370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43370#issuecomment-404242669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43370&attempt_id=96eb66be-98b6-4efd-aa2e-c1d547f9dc9d)

Attempted: bamf

Partial log (click to expand)
```
checking for references to /build in /nix/store/90sjckwdl22anj1khs58f6r4dk1riw1i-bamf-0.5.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/jk2v8kapkyyk288k0cxghzrkxb9vgggr-bamf-0.5.3-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jk2v8kapkyyk288k0cxghzrkxb9vgggr-bamf-0.5.3-dev/lib
patching script interpreter paths in /nix/store/jk2v8kapkyyk288k0cxghzrkxb9vgggr-bamf-0.5.3-dev
checking for references to /build in /nix/store/jk2v8kapkyyk288k0cxghzrkxb9vgggr-bamf-0.5.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/gbjbg6l6ykqzijckck5d8gqyxkvik8ia-bamf-0.5.3-devdoc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gbjbg6l6ykqzijckck5d8gqyxkvik8ia-bamf-0.5.3-devdoc
checking for references to /build in /nix/store/gbjbg6l6ykqzijckck5d8gqyxkvik8ia-bamf-0.5.3-devdoc...
```
