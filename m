From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: replace more ip commands
Date: Mon, 20 Aug 2018 14:57:16 +0000
Message-ID: <45383.c414346282@nixpkgs.nixlore.dev>
In-Reply-To: <45383@nixpkgs.nixlore.dev>
References: <45383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45383#issuecomment-414346282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45383&attempt_id=0d6b5ab3-3362-4623-a41b-138a2d585cea)

Attempted: zerotierone

Partial log (click to expand)
```
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gg5idrz3f11sijc17ajjhyqcgkwg36iq-zerotierone-1.2.12/bin
patching script interpreter paths in /nix/store/gg5idrz3f11sijc17ajjhyqcgkwg36iq-zerotierone-1.2.12
checking for references to /build in /nix/store/gg5idrz3f11sijc17ajjhyqcgkwg36iq-zerotierone-1.2.12...
shrinking RPATHs of ELF executables and libraries in /nix/store/ql276s66g8mbpf6qzmhn0v7dwp126cm0-zerotierone-1.2.12-man
gzipping man pages under /nix/store/ql276s66g8mbpf6qzmhn0v7dwp126cm0-zerotierone-1.2.12-man/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ql276s66g8mbpf6qzmhn0v7dwp126cm0-zerotierone-1.2.12-man
checking for references to /build in /nix/store/ql276s66g8mbpf6qzmhn0v7dwp126cm0-zerotierone-1.2.12-man...
/nix/store/gg5idrz3f11sijc17ajjhyqcgkwg36iq-zerotierone-1.2.12
```
