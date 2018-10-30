From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] regextester: 0.1.7 -> 1.0.1
Date: Tue, 30 Oct 2018 00:37:41 +0000
Message-ID: <49431.c434130633@nixpkgs.nixlore.dev>
In-Reply-To: <49431@nixpkgs.nixlore.dev>
References: <49431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49431#issuecomment-434130633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49431&attempt_id=df1d057b-79ba-471e-86c8-1fcf51ccdf4c)

Attempted: regextester

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/m49hkynamc5bcmxcr5h2bm0ijrb0dpys-regextester-1.0.1/bin/com.github.artemanufrij.regextester
shrinking RPATHs of ELF executables and libraries in /nix/store/m49hkynamc5bcmxcr5h2bm0ijrb0dpys-regextester-1.0.1
shrinking /nix/store/m49hkynamc5bcmxcr5h2bm0ijrb0dpys-regextester-1.0.1/bin/.com.github.artemanufrij.regextester-wrapped
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m49hkynamc5bcmxcr5h2bm0ijrb0dpys-regextester-1.0.1/bin
patching script interpreter paths in /nix/store/m49hkynamc5bcmxcr5h2bm0ijrb0dpys-regextester-1.0.1
checking for references to /build in /nix/store/m49hkynamc5bcmxcr5h2bm0ijrb0dpys-regextester-1.0.1...
```
