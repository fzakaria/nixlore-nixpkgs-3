From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: 0.39 -> 0.40
Date: Sun, 14 Oct 2018 01:51:54 +0000
Message-ID: <48360.c429589581@nixpkgs.nixlore.dev>
In-Reply-To: <48360@nixpkgs.nixlore.dev>
References: <48360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48360#issuecomment-429589581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48360&attempt_id=819dfca5-0b8e-4468-8d8c-60b4eb6310f0)

Attempted: spectre-meltdown-checker

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lfri3izpm3g142pfzxlss4nfiagrh23l-spectre-meltdown-checker-0.40
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lfri3izpm3g142pfzxlss4nfiagrh23l-spectre-meltdown-checker-0.40/bin
patching script interpreter paths in /nix/store/lfri3izpm3g142pfzxlss4nfiagrh23l-spectre-meltdown-checker-0.40
/nix/store/lfri3izpm3g142pfzxlss4nfiagrh23l-spectre-meltdown-checker-0.40/bin/.spectre-meltdown-checker-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lfri3izpm3g142pfzxlss4nfiagrh23l-spectre-meltdown-checker-0.40...
/nix/store/lfri3izpm3g142pfzxlss4nfiagrh23l-spectre-meltdown-checker-0.40
```
