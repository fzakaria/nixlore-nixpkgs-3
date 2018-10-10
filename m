From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Wed, 10 Oct 2018 20:30:57 +0000
Message-ID: <48173.c428720128@nixpkgs.nixlore.dev>
In-Reply-To: <48173@nixpkgs.nixlore.dev>
References: <48173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48173#issuecomment-428720128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48173&attempt_id=4ea37f9a-f09d-4f4f-9ebe-576114b53e91)

Attempted: valgrind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nnkmwiac7qg8p79i02na28b9s9sybak6-valgrind-3.14.0-man
gzipping man pages under /nix/store/nnkmwiac7qg8p79i02na28b9s9sybak6-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/nnkmwiac7qg8p79i02na28b9s9sybak6-valgrind-3.14.0-man
checking for references to /build in /nix/store/nnkmwiac7qg8p79i02na28b9s9sybak6-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/n4m9kc2ymhbbcwj3n156w9afq8sdsqsm-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/n4m9kc2ymhbbcwj3n156w9afq8sdsqsm-valgrind-3.14.0-doc
checking for references to /build in /nix/store/n4m9kc2ymhbbcwj3n156w9afq8sdsqsm-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/iic6iknfx42hcvvsnggswjc3l89byrs6-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/iic6iknfx42hcvvsnggswjc3l89byrs6-valgrind-3.14.0-debug
checking for references to /build in /nix/store/iic6iknfx42hcvvsnggswjc3l89byrs6-valgrind-3.14.0-debug...
```
