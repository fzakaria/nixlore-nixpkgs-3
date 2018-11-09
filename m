From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2djvu: 0.9.10 -> 0.9.11
Date: Fri, 09 Nov 2018 12:58:14 +0000
Message-ID: <50017.c437352181@nixpkgs.nixlore.dev>
In-Reply-To: <50017@nixpkgs.nixlore.dev>
References: <50017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50017#issuecomment-437352181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50017&attempt_id=0bc0705d-d71a-4c16-9343-f12267d845fa)

Attempted: pdf2djvu

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6z9qgr5bai3schqk0kjw8rnw3qs6vrav-pdf2djvu-0.9.11
shrinking /nix/store/6z9qgr5bai3schqk0kjw8rnw3qs6vrav-pdf2djvu-0.9.11/bin/pdf2djvu
gzipping man pages under /nix/store/6z9qgr5bai3schqk0kjw8rnw3qs6vrav-pdf2djvu-0.9.11/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6z9qgr5bai3schqk0kjw8rnw3qs6vrav-pdf2djvu-0.9.11/bin
patching script interpreter paths in /nix/store/6z9qgr5bai3schqk0kjw8rnw3qs6vrav-pdf2djvu-0.9.11
checking for references to /build in /nix/store/6z9qgr5bai3schqk0kjw8rnw3qs6vrav-pdf2djvu-0.9.11...
/nix/store/6z9qgr5bai3schqk0kjw8rnw3qs6vrav-pdf2djvu-0.9.11
```
