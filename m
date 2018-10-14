From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 6.2.4 -> 6.2.5
Date: Sun, 14 Oct 2018 14:11:05 +0000
Message-ID: <48409.c429629642@nixpkgs.nixlore.dev>
In-Reply-To: <48409@nixpkgs.nixlore.dev>
References: <48409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48409#issuecomment-429629642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48409&attempt_id=e97d7424-b44a-4f80-b85e-b3f608ea6c23)

Attempted: libpqxx

Partial log (click to expand)
```
 /nix/store/5s4072bfj6q40mhw5hgb8y4lbmgwrbga-coreutils-8.30/bin/install -c -m 644 libpqxx.pc '/nix/store/l8m1pp6kfsc4dqb3gld5rxpjna8fr6mv-libpqxx-6.2.5/lib/pkgconfig'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l8m1pp6kfsc4dqb3gld5rxpjna8fr6mv-libpqxx-6.2.5
shrinking /nix/store/l8m1pp6kfsc4dqb3gld5rxpjna8fr6mv-libpqxx-6.2.5/lib/libpqxx-6.2.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8m1pp6kfsc4dqb3gld5rxpjna8fr6mv-libpqxx-6.2.5/lib
patching script interpreter paths in /nix/store/l8m1pp6kfsc4dqb3gld5rxpjna8fr6mv-libpqxx-6.2.5
checking for references to /build in /nix/store/l8m1pp6kfsc4dqb3gld5rxpjna8fr6mv-libpqxx-6.2.5...
```
