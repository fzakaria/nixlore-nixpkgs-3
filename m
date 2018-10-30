From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regextester: 0.1.7 -> 1.0.1
Date: Tue, 30 Oct 2018 00:35:59 +0000
Message-ID: <49431.c434130376@nixpkgs.nixlore.dev>
In-Reply-To: <49431@nixpkgs.nixlore.dev>
References: <49431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49431#issuecomment-434130376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49431&attempt_id=d515ddfa-b148-4b1c-a75a-364ad043f020)

Attempted: regextester

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/izjpmsd4mn1nhkqr8aica10kzl4mz6k0-regextester-1.0.1/bin/com.github.artemanufrij.regextester
shrinking RPATHs of ELF executables and libraries in /nix/store/izjpmsd4mn1nhkqr8aica10kzl4mz6k0-regextester-1.0.1
shrinking /nix/store/izjpmsd4mn1nhkqr8aica10kzl4mz6k0-regextester-1.0.1/bin/.com.github.artemanufrij.regextester-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/izjpmsd4mn1nhkqr8aica10kzl4mz6k0-regextester-1.0.1/bin
patching script interpreter paths in /nix/store/izjpmsd4mn1nhkqr8aica10kzl4mz6k0-regextester-1.0.1
checking for references to /build in /nix/store/izjpmsd4mn1nhkqr8aica10kzl4mz6k0-regextester-1.0.1...
```
