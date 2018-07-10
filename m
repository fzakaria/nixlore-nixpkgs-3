From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: init at 10.4j
Date: Tue, 10 Jul 2018 21:35:26 +0000
Message-ID: <43302.c403973681@nixpkgs.nixlore.dev>
In-Reply-To: <43302@nixpkgs.nixlore.dev>
References: <43302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43302#issuecomment-403973681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43302&attempt_id=240f52c3-a206-401e-9775-58a93181b779)

Attempted: hyperrogue

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qb2d7zak8glskn5d0img6igrwjydmk6a-hyperrogue-10.4j
shrinking /nix/store/qb2d7zak8glskn5d0img6igrwjydmk6a-hyperrogue-10.4j/bin/hyperrogue
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qb2d7zak8glskn5d0img6igrwjydmk6a-hyperrogue-10.4j/bin
patching script interpreter paths in /nix/store/qb2d7zak8glskn5d0img6igrwjydmk6a-hyperrogue-10.4j
checking for references to /build in /nix/store/qb2d7zak8glskn5d0img6igrwjydmk6a-hyperrogue-10.4j...
/nix/store/qb2d7zak8glskn5d0img6igrwjydmk6a-hyperrogue-10.4j
```
