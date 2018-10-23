From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.6.2 -> 0.6.3
Date: Tue, 23 Oct 2018 07:36:30 +0000
Message-ID: <48858.c432130462@nixpkgs.nixlore.dev>
In-Reply-To: <48858@nixpkgs.nixlore.dev>
References: <48858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48858#issuecomment-432130462
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48858&attempt_id=51286f78-ef46-4de5-ba6a-6aecab4c707f)

Attempted: sequeler

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/pc68dix399ssrin04pr4waill7mklyns-sequeler-0.6.3/bin/com.github.alecaddd.sequeler
shrinking RPATHs of ELF executables and libraries in /nix/store/pc68dix399ssrin04pr4waill7mklyns-sequeler-0.6.3
shrinking /nix/store/pc68dix399ssrin04pr4waill7mklyns-sequeler-0.6.3/bin/.com.github.alecaddd.sequeler-wrapped
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pc68dix399ssrin04pr4waill7mklyns-sequeler-0.6.3/bin
patching script interpreter paths in /nix/store/pc68dix399ssrin04pr4waill7mklyns-sequeler-0.6.3
checking for references to /build in /nix/store/pc68dix399ssrin04pr4waill7mklyns-sequeler-0.6.3...
```
