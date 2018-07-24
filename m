From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pet: init at 0.3.2
Date: Tue, 24 Jul 2018 17:05:56 +0000
Message-ID: <44033.c407480034@nixpkgs.nixlore.dev>
In-Reply-To: <44033@nixpkgs.nixlore.dev>
References: <44033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44033#issuecomment-407480034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44033&attempt_id=a381d670-8bc8-4323-a899-34063b0fd45a)

Attempted: pet

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qnrpx2kz6jb9a68bkb9s37x1gjg7j4k1-pet-0.3.2-bin
shrinking /nix/store/qnrpx2kz6jb9a68bkb9s37x1gjg7j4k1-pet-0.3.2-bin/bin/pet
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qnrpx2kz6jb9a68bkb9s37x1gjg7j4k1-pet-0.3.2-bin/bin
patching script interpreter paths in /nix/store/qnrpx2kz6jb9a68bkb9s37x1gjg7j4k1-pet-0.3.2-bin
checking for references to /build in /nix/store/qnrpx2kz6jb9a68bkb9s37x1gjg7j4k1-pet-0.3.2-bin...
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
/nix/store/qnrpx2kz6jb9a68bkb9s37x1gjg7j4k1-pet-0.3.2-bin
```
