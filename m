From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: 1.7.1 -> 1.7.2
Date: Fri, 15 Jun 2018 01:56:03 +0000
Message-ID: <42049.c397490539@nixpkgs.nixlore.dev>
In-Reply-To: <42049@nixpkgs.nixlore.dev>
References: <42049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42049#issuecomment-397490539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42049&attempt_id=0abb5d4d-b738-464c-80bf-6c7ed1d52051)

Attempted: pass

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7lf3asc6cg5j6nzy016dyinalmgbhskx-password-store-1.7.2
gzipping man pages under /nix/store/7lf3asc6cg5j6nzy016dyinalmgbhskx-password-store-1.7.2/share/man/
strip is /nix/store/3c42aixy417vmgs0h5yl5806zx81qz8y-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7lf3asc6cg5j6nzy016dyinalmgbhskx-password-store-1.7.2/lib  /nix/store/7lf3asc6cg5j6nzy016dyinalmgbhskx-password-store-1.7.2/bin
patching script interpreter paths in /nix/store/7lf3asc6cg5j6nzy016dyinalmgbhskx-password-store-1.7.2
/nix/store/7lf3asc6cg5j6nzy016dyinalmgbhskx-password-store-1.7.2/bin/passmenu: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/bkjfiwh7v0gbxfrynvm9xzj2h0xid604-bash-4.4-p19/bin/bash"
/nix/store/7lf3asc6cg5j6nzy016dyinalmgbhskx-password-store-1.7.2/bin/pass: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/bkjfiwh7v0gbxfrynvm9xzj2h0xid604-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/7lf3asc6cg5j6nzy016dyinalmgbhskx-password-store-1.7.2...
/nix/store/7lf3asc6cg5j6nzy016dyinalmgbhskx-password-store-1.7.2
```
