From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigal: 1.4.0 -> 1.4.1
Date: Sun, 14 Oct 2018 03:01:28 +0000
Message-ID: <48369.c429592433@nixpkgs.nixlore.dev>
In-Reply-To: <48369@nixpkgs.nixlore.dev>
References: <48369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48369#issuecomment-429592433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48369&attempt_id=79010b5d-6828-4799-bd65-e0380cfe03ce)

Attempted: sigal

Partial log (click to expand)
```
Successfully installed sigal-1.4.1
/build/sigal-1.4.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hgmfrfymg46kx55zp948h21sysg1iw56-sigal-1.4.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hgmfrfymg46kx55zp948h21sysg1iw56-sigal-1.4.1/lib  /nix/store/hgmfrfymg46kx55zp948h21sysg1iw56-sigal-1.4.1/bin
patching script interpreter paths in /nix/store/hgmfrfymg46kx55zp948h21sysg1iw56-sigal-1.4.1
checking for references to /build in /nix/store/hgmfrfymg46kx55zp948h21sysg1iw56-sigal-1.4.1...
wrapping `/nix/store/hgmfrfymg46kx55zp948h21sysg1iw56-sigal-1.4.1/bin/sigal'...
pytestcachePhase
```
