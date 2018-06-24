From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.obconf-qt: 0.12.0 -> 0.13.0
Date: Sun, 24 Jun 2018 02:56:52 +0000
Message-ID: <42475.c399724982@nixpkgs.nixlore.dev>
In-Reply-To: <42475@nixpkgs.nixlore.dev>
References: <42475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42475#issuecomment-399724982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42475&attempt_id=d4f3bf52-78d0-4799-8fac-cac264872e8d)

Attempted: lxqt.obconf-qt

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8sixxrkxdsqd1x37m32jlraa3193ahl6-obconf-qt-0.13.0
shrinking /nix/store/8sixxrkxdsqd1x37m32jlraa3193ahl6-obconf-qt-0.13.0/bin/obconf-qt
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8sixxrkxdsqd1x37m32jlraa3193ahl6-obconf-qt-0.13.0/bin
patching script interpreter paths in /nix/store/8sixxrkxdsqd1x37m32jlraa3193ahl6-obconf-qt-0.13.0
checking for references to /build in /nix/store/8sixxrkxdsqd1x37m32jlraa3193ahl6-obconf-qt-0.13.0...
postPatchMkspecs
/nix/store/8sixxrkxdsqd1x37m32jlraa3193ahl6-obconf-qt-0.13.0
```
