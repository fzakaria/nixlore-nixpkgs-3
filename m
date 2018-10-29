From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bb: add Darwin compatibility
Date: Mon, 29 Oct 2018 11:02:01 +0000
Message-ID: <49079.c433869941@nixpkgs.nixlore.dev>
In-Reply-To: <49079@nixpkgs.nixlore.dev>
References: <49079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49079#issuecomment-433869941
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49079&attempt_id=2c0f3b56-d293-4288-9315-d643ffab0f38)

Attempted: bb

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/m6f9l3r27q2g14rcynlawdyradlyd08f-bb-1.3rc1/man to /nix/store/m6f9l3r27q2g14rcynlawdyradlyd08f-bb-1.3rc1/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/m6f9l3r27q2g14rcynlawdyradlyd08f-bb-1.3rc1
shrinking /nix/store/m6f9l3r27q2g14rcynlawdyradlyd08f-bb-1.3rc1/bin/bb
gzipping man pages under /nix/store/m6f9l3r27q2g14rcynlawdyradlyd08f-bb-1.3rc1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6f9l3r27q2g14rcynlawdyradlyd08f-bb-1.3rc1/bin
patching script interpreter paths in /nix/store/m6f9l3r27q2g14rcynlawdyradlyd08f-bb-1.3rc1
checking for references to /build in /nix/store/m6f9l3r27q2g14rcynlawdyradlyd08f-bb-1.3rc1...
/nix/store/m6f9l3r27q2g14rcynlawdyradlyd08f-bb-1.3rc1
```
