From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: 0.99.1 -> 0.99.2
Date: Wed, 04 Jul 2018 10:06:57 +0000
Message-ID: <43011.c402432260@nixpkgs.nixlore.dev>
In-Reply-To: <43011@nixpkgs.nixlore.dev>
References: <43011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43011#issuecomment-402432260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43011&attempt_id=7a428c3a-d411-425c-b784-2a3769bd06ee)

Attempted: flatpak

Partial log (click to expand)
```
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vs8ivmmgpvvhf13v8lfxjx0bm6ff5nsp-flatpak-0.99.2-doc
checking for references to /build in /nix/store/vs8ivmmgpvvhf13v8lfxjx0bm6ff5nsp-flatpak-0.99.2-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/9wl6jdhnxi7i5im6l6c53sj914km9j11-flatpak-0.99.2-installedTests
shrinking /nix/store/9wl6jdhnxi7i5im6l6c53sj914km9j11-flatpak-0.99.2-installedTests/libexec/installed-tests/flatpak/testlibrary
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9wl6jdhnxi7i5im6l6c53sj914km9j11-flatpak-0.99.2-installedTests/libexec
patching script interpreter paths in /nix/store/9wl6jdhnxi7i5im6l6c53sj914km9j11-flatpak-0.99.2-installedTests
checking for references to /build in /nix/store/9wl6jdhnxi7i5im6l6c53sj914km9j11-flatpak-0.99.2-installedTests...
/nix/store/4gv58a7vkwi7i7p526dvjqhh2xl0pf7w-flatpak-0.99.2
```
