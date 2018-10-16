From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homebank: 5.2.1 -> 5.2.2
Date: Tue, 16 Oct 2018 04:06:45 +0000
Message-ID: <48502.c430093872@nixpkgs.nixlore.dev>
In-Reply-To: <48502@nixpkgs.nixlore.dev>
References: <48502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48502#issuecomment-430093872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48502&attempt_id=3b333015-6337-4782-b105-1d4114e8c1c1)

Attempted: homebank

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/8i6456i909dy8jpl97sbsa3vxkx809fx-homebank-5.2.2/bin/homebank
shrinking RPATHs of ELF executables and libraries in /nix/store/8i6456i909dy8jpl97sbsa3vxkx809fx-homebank-5.2.2
shrinking /nix/store/8i6456i909dy8jpl97sbsa3vxkx809fx-homebank-5.2.2/bin/.homebank-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8i6456i909dy8jpl97sbsa3vxkx809fx-homebank-5.2.2/bin
patching script interpreter paths in /nix/store/8i6456i909dy8jpl97sbsa3vxkx809fx-homebank-5.2.2
checking for references to /build in /nix/store/8i6456i909dy8jpl97sbsa3vxkx809fx-homebank-5.2.2...
/nix/store/8i6456i909dy8jpl97sbsa3vxkx809fx-homebank-5.2.2
```
