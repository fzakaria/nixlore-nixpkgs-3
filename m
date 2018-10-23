From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_repack: 1.4.3 -> 1.4.4
Date: Tue, 23 Oct 2018 22:29:49 +0000
Message-ID: <48925.c432445134@nixpkgs.nixlore.dev>
In-Reply-To: <48925@nixpkgs.nixlore.dev>
References: <48925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48925#issuecomment-432445134
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48925&attempt_id=83e87d12-b7d7-4502-a00c-978a6ba2ac9f)

Attempted: pg_repack

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5rbyznkr3zxip592zxc2z8nr367b9aa3-pg_repack-1.4.4
shrinking /nix/store/5rbyznkr3zxip592zxc2z8nr367b9aa3-pg_repack-1.4.4/bin/pg_repack
shrinking /nix/store/5rbyznkr3zxip592zxc2z8nr367b9aa3-pg_repack-1.4.4/lib/pg_repack.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5rbyznkr3zxip592zxc2z8nr367b9aa3-pg_repack-1.4.4/lib  /nix/store/5rbyznkr3zxip592zxc2z8nr367b9aa3-pg_repack-1.4.4/bin
patching script interpreter paths in /nix/store/5rbyznkr3zxip592zxc2z8nr367b9aa3-pg_repack-1.4.4
checking for references to /build in /nix/store/5rbyznkr3zxip592zxc2z8nr367b9aa3-pg_repack-1.4.4...
/nix/store/5rbyznkr3zxip592zxc2z8nr367b9aa3-pg_repack-1.4.4
```
