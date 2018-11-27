From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Apply upstream patch for Makefile race in coregrind
Date: Tue, 27 Nov 2018 12:05:08 +0000
Message-ID: <51107.c442035017@nixpkgs.nixlore.dev>
In-Reply-To: <51107@nixpkgs.nixlore.dev>
References: <51107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51107#issuecomment-442035017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51107&attempt_id=8186ba7e-b746-4249-9472-9a8e6fd1c6fb)

Attempted: valgrind

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/a3cxvxcbxwb932vyd8by0df844a5zgrz-valgrind-3.14.0-man
gzipping man pages under /nix/store/a3cxvxcbxwb932vyd8by0df844a5zgrz-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/a3cxvxcbxwb932vyd8by0df844a5zgrz-valgrind-3.14.0-man
checking for references to /build/ in /nix/store/a3cxvxcbxwb932vyd8by0df844a5zgrz-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/nrx9xlvadg7sblsqx9xr0kap81bch1bn-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/nrx9xlvadg7sblsqx9xr0kap81bch1bn-valgrind-3.14.0-doc
checking for references to /build/ in /nix/store/nrx9xlvadg7sblsqx9xr0kap81bch1bn-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/597s26lr4nxwj9qn6hgfakill568n10w-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/597s26lr4nxwj9qn6hgfakill568n10w-valgrind-3.14.0-debug
checking for references to /build/ in /nix/store/597s26lr4nxwj9qn6hgfakill568n10w-valgrind-3.14.0-debug...
```
