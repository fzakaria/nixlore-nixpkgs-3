From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jameica: add darwin support
Date: Sun, 12 Aug 2018 22:45:28 +0000
Message-ID: <44953.c412377096@nixpkgs.nixlore.dev>
In-Reply-To: <44953@nixpkgs.nixlore.dev>
References: <44953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44953#issuecomment-412377096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44953&attempt_id=823bd178-c759-404b-a358-ff4eda89e0da)

Attempted: jameica

Partial log (click to expand)
```
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lr7ij2wslhhzd6jyj0xxrajfim0p4y0f-jameica-2.8.1-449
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lr7ij2wslhhzd6jyj0xxrajfim0p4y0f-jameica-2.8.1-449/lib  /nix/store/lr7ij2wslhhzd6jyj0xxrajfim0p4y0f-jameica-2.8.1-449/libexec  /nix/store/lr7ij2wslhhzd6jyj0xxrajfim0p4y0f-jameica-2.8.1-449/bin
patching script interpreter paths in /nix/store/lr7ij2wslhhzd6jyj0xxrajfim0p4y0f-jameica-2.8.1-449
checking for references to /build in /nix/store/lr7ij2wslhhzd6jyj0xxrajfim0p4y0f-jameica-2.8.1-449...
/nix/store/lr7ij2wslhhzd6jyj0xxrajfim0p4y0f-jameica-2.8.1-449
```
