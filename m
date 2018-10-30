From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regextester: 0.1.7 -> 1.0.1
Date: Tue, 30 Oct 2018 13:42:31 +0000
Message-ID: <49431.c434305465@nixpkgs.nixlore.dev>
In-Reply-To: <49431@nixpkgs.nixlore.dev>
References: <49431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49431#issuecomment-434305465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49431&attempt_id=122363dd-2a39-4a80-8f62-17247f94e7db)

Attempted: regextester

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/3valwys16njylxhav63ga293cdzlh7w9-regextester-1.0.1/bin/com.github.artemanufrij.regextester
shrinking RPATHs of ELF executables and libraries in /nix/store/3valwys16njylxhav63ga293cdzlh7w9-regextester-1.0.1
shrinking /nix/store/3valwys16njylxhav63ga293cdzlh7w9-regextester-1.0.1/bin/.com.github.artemanufrij.regextester-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3valwys16njylxhav63ga293cdzlh7w9-regextester-1.0.1/bin
patching script interpreter paths in /nix/store/3valwys16njylxhav63ga293cdzlh7w9-regextester-1.0.1
checking for references to /build in /nix/store/3valwys16njylxhav63ga293cdzlh7w9-regextester-1.0.1...
```
