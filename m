From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vala=5F0=5F38:_0.38.4_=E2=86=92_0.38.8?=
Date: Thu, 22 Mar 2018 13:55:16 +0000
Message-ID: <36469.c375314304@nixpkgs.nixlore.dev>
In-Reply-To: <36469@nixpkgs.nixlore.dev>
References: <36469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36469#issuecomment-375314304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36469&attempt_id=b4bd2b6a-45e8-4aed-87f9-60823935ef8b)

Attempted: vala_0_38

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3354d5dyrhh3zl3cxr4rzhwf6svis4k6-vala-0.38.8/lib  /nix/store/3354d5dyrhh3zl3cxr4rzhwf6svis4k6-vala-0.38.8/bin
patching script interpreter paths in /nix/store/3354d5dyrhh3zl3cxr4rzhwf6svis4k6-vala-0.38.8
/nix/store/3354d5dyrhh3zl3cxr4rzhwf6svis4k6-vala-0.38.8/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3354d5dyrhh3zl3cxr4rzhwf6svis4k6-vala-0.38.8...
shrinking RPATHs of ELF executables and libraries in /nix/store/l2xfx66yrdjclzrsqzhaygwwrdhvqn6r-vala-0.38.8-devdoc
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/l2xfx66yrdjclzrsqzhaygwwrdhvqn6r-vala-0.38.8-devdoc
checking for references to /build in /nix/store/l2xfx66yrdjclzrsqzhaygwwrdhvqn6r-vala-0.38.8-devdoc...
/nix/store/3354d5dyrhh3zl3cxr4rzhwf6svis4k6-vala-0.38.8
```
