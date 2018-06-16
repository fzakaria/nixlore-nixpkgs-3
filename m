From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix the problem of kiwisolver not compling in macOS
Date: Sat, 16 Jun 2018 00:30:58 +0000
Message-ID: <42074.c397772852@nixpkgs.nixlore.dev>
In-Reply-To: <42074@nixpkgs.nixlore.dev>
References: <42074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42074#issuecomment-397772852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42074&attempt_id=05befdc8-6e6d-4017-b509-3b72ebf12d2c)

Attempted: python.pkgs.kiwisolver, python3.pkgs.kiwisolver

Partial log (click to expand)
```
/build/kiwisolver-1.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m2krl2sbgy3x4iayffczbifas9qiq6fp-python2.7-kiwisolver-1.0.1
shrinking /nix/store/m2krl2sbgy3x4iayffczbifas9qiq6fp-python2.7-kiwisolver-1.0.1/lib/python2.7/site-packages/kiwisolver.so
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m2krl2sbgy3x4iayffczbifas9qiq6fp-python2.7-kiwisolver-1.0.1/lib
patching script interpreter paths in /nix/store/m2krl2sbgy3x4iayffczbifas9qiq6fp-python2.7-kiwisolver-1.0.1
checking for references to /build in /nix/store/m2krl2sbgy3x4iayffczbifas9qiq6fp-python2.7-kiwisolver-1.0.1...
/nix/store/m2krl2sbgy3x4iayffczbifas9qiq6fp-python2.7-kiwisolver-1.0.1
/nix/store/0pz3xqw927fp3rc6ivx6nrih11p1s28k-python3.6-kiwisolver-1.0.1
```
