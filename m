From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musl: provide 'iconv' utility like other libc's
Date: Wed, 25 Apr 2018 14:45:31 +0000
Message-ID: <39486.c384313404@nixpkgs.nixlore.dev>
In-Reply-To: <39486@nixpkgs.nixlore.dev>
References: <39486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39486#issuecomment-384313404
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39486&attempt_id=c1a2c5b1-a86e-4b77-9654-92aa91d98ba4)

Attempted: musl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9x1nkkbphxc29xj5j1j6c8y04s8cvk4w-musl-1.1.19-dev
patching script interpreter paths in /nix/store/9x1nkkbphxc29xj5j1j6c8y04s8cvk4w-musl-1.1.19-dev
/nix/store/9x1nkkbphxc29xj5j1j6c8y04s8cvk4w-musl-1.1.19-dev/bin/ld.musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/9x1nkkbphxc29xj5j1j6c8y04s8cvk4w-musl-1.1.19-dev/bin/musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/9x1nkkbphxc29xj5j1j6c8y04s8cvk4w-musl-1.1.19-dev/bin/musl-gcc: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/9x1nkkbphxc29xj5j1j6c8y04s8cvk4w-musl-1.1.19-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/l3c79lr7dzwhcqygwzmsghclfx7ybd4n-musl-1.1.19-debug
patching script interpreter paths in /nix/store/l3c79lr7dzwhcqygwzmsghclfx7ybd4n-musl-1.1.19-debug
checking for references to /build in /nix/store/l3c79lr7dzwhcqygwzmsghclfx7ybd4n-musl-1.1.19-debug...
/nix/store/v79r27r77vynjbxvl5qz96lc09d9vrbj-musl-1.1.19
```
