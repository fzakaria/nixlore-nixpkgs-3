From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbake: 2.6.1 -> 2.6.2
Date: Sun, 14 Oct 2018 15:33:11 +0000
Message-ID: <48420.c429636018@nixpkgs.nixlore.dev>
In-Reply-To: <48420@nixpkgs.nixlore.dev>
References: <48420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48420#issuecomment-429636018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48420&attempt_id=a09d23b2-5285-45d0-8483-2989baf10b34)

Attempted: jbake

Partial log (click to expand)
```
'lib/asm-util-5.0.3.jar' -> '/nix/store/nkkqw31a79zwmd7w140lndm8xi32rfr7-jbake-2.6.2/lib/asm-util-5.0.3.jar'
'lib/asm-tree-5.0.3.jar' -> '/nix/store/nkkqw31a79zwmd7w140lndm8xi32rfr7-jbake-2.6.2/lib/asm-tree-5.0.3.jar'
'lib/asm-5.0.3.jar' -> '/nix/store/nkkqw31a79zwmd7w140lndm8xi32rfr7-jbake-2.6.2/lib/asm-5.0.3.jar'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nkkqw31a79zwmd7w140lndm8xi32rfr7-jbake-2.6.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nkkqw31a79zwmd7w140lndm8xi32rfr7-jbake-2.6.2/lib  /nix/store/nkkqw31a79zwmd7w140lndm8xi32rfr7-jbake-2.6.2/bin
patching script interpreter paths in /nix/store/nkkqw31a79zwmd7w140lndm8xi32rfr7-jbake-2.6.2
checking for references to /build in /nix/store/nkkqw31a79zwmd7w140lndm8xi32rfr7-jbake-2.6.2...
/nix/store/nkkqw31a79zwmd7w140lndm8xi32rfr7-jbake-2.6.2
```
