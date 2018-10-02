From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmfocus: init at 1.0.2
Date: Tue, 02 Oct 2018 14:25:25 +0000
Message-ID: <47662.c426293976@nixpkgs.nixlore.dev>
In-Reply-To: <47662@nixpkgs.nixlore.dev>
References: <47662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47662#issuecomment-426293976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47662&attempt_id=f6ae129c-0d74-44bb-8703-94de73c24a61)

Attempted: wmfocus

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9lzl18a7z36cffkwrikn1pfkxgajx9q1-wmfocus-1.0.2
shrinking /nix/store/9lzl18a7z36cffkwrikn1pfkxgajx9q1-wmfocus-1.0.2/bin/wmfocus
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9lzl18a7z36cffkwrikn1pfkxgajx9q1-wmfocus-1.0.2/bin
patching script interpreter paths in /nix/store/9lzl18a7z36cffkwrikn1pfkxgajx9q1-wmfocus-1.0.2
checking for references to /build in /nix/store/9lzl18a7z36cffkwrikn1pfkxgajx9q1-wmfocus-1.0.2...
/nix/store/9lzl18a7z36cffkwrikn1pfkxgajx9q1-wmfocus-1.0.2
```
