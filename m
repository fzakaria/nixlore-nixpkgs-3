From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: update url to patch file
Date: Thu, 09 Aug 2018 19:52:27 +0000
Message-ID: <44815.c411876524@nixpkgs.nixlore.dev>
In-Reply-To: <44815@nixpkgs.nixlore.dev>
References: <44815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44815#issuecomment-411876524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44815&attempt_id=ce01ac5c-bdaa-48a2-b033-fe29509f6825)

Attempted: libtiff

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5pj4ixw6zjz3bk9zx3jpadmvxjj5vai6-libtiff-4.0.9-man
gzipping man pages under /nix/store/5pj4ixw6zjz3bk9zx3jpadmvxjj5vai6-libtiff-4.0.9-man/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5pj4ixw6zjz3bk9zx3jpadmvxjj5vai6-libtiff-4.0.9-man
checking for references to /build in /nix/store/5pj4ixw6zjz3bk9zx3jpadmvxjj5vai6-libtiff-4.0.9-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/461vvqlasjgdk9q44g78mkhqn78wwb0i-libtiff-4.0.9-doc
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/461vvqlasjgdk9q44g78mkhqn78wwb0i-libtiff-4.0.9-doc
checking for references to /build in /nix/store/461vvqlasjgdk9q44g78mkhqn78wwb0i-libtiff-4.0.9-doc...
/nix/store/2f419xamn2saihwibdaq65zikqd62g3m-libtiff-4.0.9-bin
```
