From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2djvu: 0.9.10 -> 0.9.11
Date: Fri, 09 Nov 2018 13:12:57 +0000
Message-ID: <50017.c437355528@nixpkgs.nixlore.dev>
In-Reply-To: <50017@nixpkgs.nixlore.dev>
References: <50017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50017#issuecomment-437355528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50017&attempt_id=4cadc857-6e77-43a0-9453-8d3c57918657)

Attempted: pdf2djvu

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4vj0mxzqgsdfanf2p1ni58ppvw2brab2-pdf2djvu-0.9.11
shrinking /nix/store/4vj0mxzqgsdfanf2p1ni58ppvw2brab2-pdf2djvu-0.9.11/bin/pdf2djvu
gzipping man pages under /nix/store/4vj0mxzqgsdfanf2p1ni58ppvw2brab2-pdf2djvu-0.9.11/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4vj0mxzqgsdfanf2p1ni58ppvw2brab2-pdf2djvu-0.9.11/bin
patching script interpreter paths in /nix/store/4vj0mxzqgsdfanf2p1ni58ppvw2brab2-pdf2djvu-0.9.11
checking for references to /build in /nix/store/4vj0mxzqgsdfanf2p1ni58ppvw2brab2-pdf2djvu-0.9.11...
/nix/store/4vj0mxzqgsdfanf2p1ni58ppvw2brab2-pdf2djvu-0.9.11
```
