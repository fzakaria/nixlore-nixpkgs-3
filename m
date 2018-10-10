From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.13.0 -> 3.14.0
Date: Wed, 10 Oct 2018 19:58:14 +0000
Message-ID: <48173.c428709593@nixpkgs.nixlore.dev>
In-Reply-To: <48173@nixpkgs.nixlore.dev>
References: <48173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48173#issuecomment-428709593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48173&attempt_id=1110be53-64f3-4b80-a59f-759d6147a29f)

Attempted: valgrind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/px4prchvbbk2505smhlgpjnll9vafga1-valgrind-3.14.0-man
gzipping man pages under /nix/store/px4prchvbbk2505smhlgpjnll9vafga1-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/px4prchvbbk2505smhlgpjnll9vafga1-valgrind-3.14.0-man
checking for references to /build in /nix/store/px4prchvbbk2505smhlgpjnll9vafga1-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/2a3n18l3a2i1yjaaxcr3s0z8d18qpxwc-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/2a3n18l3a2i1yjaaxcr3s0z8d18qpxwc-valgrind-3.14.0-doc
checking for references to /build in /nix/store/2a3n18l3a2i1yjaaxcr3s0z8d18qpxwc-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/5fivj58spv17pa94gd9rlc75bkiq5sya-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/5fivj58spv17pa94gd9rlc75bkiq5sya-valgrind-3.14.0-debug
checking for references to /build in /nix/store/5fivj58spv17pa94gd9rlc75bkiq5sya-valgrind-3.14.0-debug...
```
