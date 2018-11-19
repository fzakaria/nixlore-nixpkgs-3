From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granite: 5.2.0 -> 5.2.1
Date: Mon, 19 Nov 2018 15:43:47 +0000
Message-ID: <50737.c439937729@nixpkgs.nixlore.dev>
In-Reply-To: <50737@nixpkgs.nixlore.dev>
References: <50737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50737#issuecomment-439937729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50737&attempt_id=01b38986-d1f6-4e87-aed0-c40931098c14)

Attempted: taxi, tootle, quilter, notejot, regextester, aesop, spice-up, vocal, hashit, deepin.deepin-wm, sequeler, bookworm, nasc

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/vbhjwnfaa68vpzfvmvgr9b5l1kjqrqz3-vocal-2.3.0/bin/com.github.needle-and-thread.vocal
shrinking RPATHs of ELF executables and libraries in /nix/store/vbhjwnfaa68vpzfvmvgr9b5l1kjqrqz3-vocal-2.3.0
shrinking /nix/store/vbhjwnfaa68vpzfvmvgr9b5l1kjqrqz3-vocal-2.3.0/bin/.com.github.needle-and-thread.vocal-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vbhjwnfaa68vpzfvmvgr9b5l1kjqrqz3-vocal-2.3.0/bin
patching script interpreter paths in /nix/store/vbhjwnfaa68vpzfvmvgr9b5l1kjqrqz3-vocal-2.3.0
checking for references to /build in /nix/store/vbhjwnfaa68vpzfvmvgr9b5l1kjqrqz3-vocal-2.3.0...
```
