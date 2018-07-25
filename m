From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add qcomicbook.
Date: Wed, 25 Jul 2018 03:57:53 +0000
Message-ID: <44074.c407625760@nixpkgs.nixlore.dev>
In-Reply-To: <44074@nixpkgs.nixlore.dev>
References: <44074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44074#issuecomment-407625760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44074&attempt_id=edf68497-3674-4d8c-a414-4f80eeb6bbf3)

Attempted: qcomicbook

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rkcp9xdsmzpfpwkznhzwrfq0c271dd0b-qcomicbook-0.9.1
shrinking /nix/store/rkcp9xdsmzpfpwkznhzwrfq0c271dd0b-qcomicbook-0.9.1/bin/qcomicbook
gzipping man pages under /nix/store/rkcp9xdsmzpfpwkznhzwrfq0c271dd0b-qcomicbook-0.9.1/share/man/
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rkcp9xdsmzpfpwkznhzwrfq0c271dd0b-qcomicbook-0.9.1/bin
patching script interpreter paths in /nix/store/rkcp9xdsmzpfpwkznhzwrfq0c271dd0b-qcomicbook-0.9.1
checking for references to /build in /nix/store/rkcp9xdsmzpfpwkznhzwrfq0c271dd0b-qcomicbook-0.9.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/rkcp9xdsmzpfpwkznhzwrfq0c271dd0b-qcomicbook-0.9.1
```
