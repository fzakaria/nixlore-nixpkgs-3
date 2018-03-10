From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcgiwrap: fix build with gcc7
Date: Sat, 10 Mar 2018 22:47:24 +0000
Message-ID: <36766.c372073406@nixpkgs.nixlore.dev>
In-Reply-To: <36766@nixpkgs.nixlore.dev>
References: <36766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36766#issuecomment-372073406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36766&attempt_id=5edb0109-2b81-4022-99bf-ba3d84a25f16)

Partial log (click to expand)
```
moving /nix/store/9488fzfs8cljyh3vgfdfbpk6bv8npjvj-fcgiwrap-1.1.0/man to /nix/store/9488fzfs8cljyh3vgfdfbpk6bv8npjvj-fcgiwrap-1.1.0/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/9488fzfs8cljyh3vgfdfbpk6bv8npjvj-fcgiwrap-1.1.0
shrinking /nix/store/9488fzfs8cljyh3vgfdfbpk6bv8npjvj-fcgiwrap-1.1.0/sbin/fcgiwrap
gzipping man pages under /nix/store/9488fzfs8cljyh3vgfdfbpk6bv8npjvj-fcgiwrap-1.1.0/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9488fzfs8cljyh3vgfdfbpk6bv8npjvj-fcgiwrap-1.1.0/sbin
patching script interpreter paths in /nix/store/9488fzfs8cljyh3vgfdfbpk6bv8npjvj-fcgiwrap-1.1.0
checking for references to /build in /nix/store/9488fzfs8cljyh3vgfdfbpk6bv8npjvj-fcgiwrap-1.1.0...
moving /nix/store/9488fzfs8cljyh3vgfdfbpk6bv8npjvj-fcgiwrap-1.1.0/sbin/* to /nix/store/9488fzfs8cljyh3vgfdfbpk6bv8npjvj-fcgiwrap-1.1.0/bin
/nix/store/9488fzfs8cljyh3vgfdfbpk6bv8npjvj-fcgiwrap-1.1.0
```
