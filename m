From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Apply upstream patch for Makefile race in coregrind
Date: Tue, 27 Nov 2018 12:06:14 +0000
Message-ID: <51107.c442035345@nixpkgs.nixlore.dev>
In-Reply-To: <51107@nixpkgs.nixlore.dev>
References: <51107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51107#issuecomment-442035345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51107&attempt_id=2c6822a1-7563-43a2-9ce2-d4295cfa256f)

Attempted: valgrind

Partial log (click to expand)
```
gzipping man pages under /nix/store/5n1yw2aa25rcd6fwipsvir0rxwq84qx7-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/5n1yw2aa25rcd6fwipsvir0rxwq84qx7-valgrind-3.14.0-man
checking for references to /build/ in /nix/store/5n1yw2aa25rcd6fwipsvir0rxwq84qx7-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/b3bj4saq1rnhhj5qaa987035qw4ll440-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/b3bj4saq1rnhhj5qaa987035qw4ll440-valgrind-3.14.0-doc
checking for references to /build/ in /nix/store/b3bj4saq1rnhhj5qaa987035qw4ll440-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/05x6hzqgqc32hnlgmgxjiklkgxb9v6av-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/05x6hzqgqc32hnlgmgxjiklkgxb9v6av-valgrind-3.14.0-debug
checking for references to /build/ in /nix/store/05x6hzqgqc32hnlgmgxjiklkgxb9v6av-valgrind-3.14.0-debug...
/nix/store/flgb5zfdc43kn1d8b3gli31gnvg0dndc-valgrind-3.14.0
```
