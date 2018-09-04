From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.1.19 -> 1.1.20
Date: Tue, 04 Sep 2018 21:24:22 +0000
Message-ID: <46064.c418522949@nixpkgs.nixlore.dev>
In-Reply-To: <46064@nixpkgs.nixlore.dev>
References: <46064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46064#issuecomment-418522949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46064&attempt_id=4f8a1afa-e2be-4e83-8074-7de188ea3ed4)

Attempted: musl

Partial log (click to expand)
```
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/xiavjw941gdmiv21d5dmm1l31dih1kr1-musl-1.1.20-dev
patching script interpreter paths in /nix/store/xiavjw941gdmiv21d5dmm1l31dih1kr1-musl-1.1.20-dev
/nix/store/xiavjw941gdmiv21d5dmm1l31dih1kr1-musl-1.1.20-dev/bin/musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/xiavjw941gdmiv21d5dmm1l31dih1kr1-musl-1.1.20-dev/bin/ld.musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/xiavjw941gdmiv21d5dmm1l31dih1kr1-musl-1.1.20-dev/bin/musl-gcc: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xiavjw941gdmiv21d5dmm1l31dih1kr1-musl-1.1.20-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/94694jpfy1ys3riavr7f1c6ymzhmkxkb-musl-1.1.20-debug
patching script interpreter paths in /nix/store/94694jpfy1ys3riavr7f1c6ymzhmkxkb-musl-1.1.20-debug
checking for references to /build in /nix/store/94694jpfy1ys3riavr7f1c6ymzhmkxkb-musl-1.1.20-debug...
```
