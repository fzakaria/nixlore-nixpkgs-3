From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: enable debug info
Date: Mon, 24 Sep 2018 15:30:45 +0000
Message-ID: <47251.c424017635@nixpkgs.nixlore.dev>
In-Reply-To: <47251@nixpkgs.nixlore.dev>
References: <47251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47251#issuecomment-424017635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47251&attempt_id=5acfa669-0bb1-4263-91a4-1808329aac5e)

Attempted: valgrind

Partial log (click to expand)
```
gzipping man pages under /nix/store/74ldsik21m0gy7wx03jax3ydz9gnx1mq-valgrind-3.13.0-man/share/man/
patching script interpreter paths in /nix/store/74ldsik21m0gy7wx03jax3ydz9gnx1mq-valgrind-3.13.0-man
checking for references to /build in /nix/store/74ldsik21m0gy7wx03jax3ydz9gnx1mq-valgrind-3.13.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/y51y5sz4ixm0nb44699lmbgamxh4r69m-valgrind-3.13.0-doc
patching script interpreter paths in /nix/store/y51y5sz4ixm0nb44699lmbgamxh4r69m-valgrind-3.13.0-doc
checking for references to /build in /nix/store/y51y5sz4ixm0nb44699lmbgamxh4r69m-valgrind-3.13.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/zyzs15bidgdpfijmzlslws97bpqx2z6v-valgrind-3.13.0-debug
patching script interpreter paths in /nix/store/zyzs15bidgdpfijmzlslws97bpqx2z6v-valgrind-3.13.0-debug
checking for references to /build in /nix/store/zyzs15bidgdpfijmzlslws97bpqx2z6v-valgrind-3.13.0-debug...
/nix/store/rcqny3f04ys0yaisqwc9az5p5cyack7k-valgrind-3.13.0
```
