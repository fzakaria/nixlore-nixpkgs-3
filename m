From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigrok-cli: 0.7.0 -> 0.7.1
Date: Thu, 08 Nov 2018 22:18:34 +0000
Message-ID: <49949.c437176544@nixpkgs.nixlore.dev>
In-Reply-To: <49949@nixpkgs.nixlore.dev>
References: <49949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49949#issuecomment-437176544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49949&attempt_id=3e36b471-93c1-4b8a-9416-e63291d90c6d)

Attempted: sigrok-cli

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fq4m9h4irfbd1vd7g2cy249paw9awc4d-sigrok-cli-0.7.1
shrinking /nix/store/fq4m9h4irfbd1vd7g2cy249paw9awc4d-sigrok-cli-0.7.1/bin/sigrok-cli
gzipping man pages under /nix/store/fq4m9h4irfbd1vd7g2cy249paw9awc4d-sigrok-cli-0.7.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fq4m9h4irfbd1vd7g2cy249paw9awc4d-sigrok-cli-0.7.1/bin
patching script interpreter paths in /nix/store/fq4m9h4irfbd1vd7g2cy249paw9awc4d-sigrok-cli-0.7.1
checking for references to /build in /nix/store/fq4m9h4irfbd1vd7g2cy249paw9awc4d-sigrok-cli-0.7.1...
/nix/store/fq4m9h4irfbd1vd7g2cy249paw9awc4d-sigrok-cli-0.7.1
```
