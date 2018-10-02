From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmfocus: init at 1.0.2
Date: Tue, 02 Oct 2018 15:32:33 +0000
Message-ID: <47662.c426319681@nixpkgs.nixlore.dev>
In-Reply-To: <47662@nixpkgs.nixlore.dev>
References: <47662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47662#issuecomment-426319681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47662&attempt_id=8e648052-6a47-40d1-9f7d-a2a9193c029e)

Attempted: wmfocus

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bhff4if209zj680a6a31j4w6hx4sj2rx-wmfocus-1.0.2
shrinking /nix/store/bhff4if209zj680a6a31j4w6hx4sj2rx-wmfocus-1.0.2/bin/wmfocus
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bhff4if209zj680a6a31j4w6hx4sj2rx-wmfocus-1.0.2/bin
patching script interpreter paths in /nix/store/bhff4if209zj680a6a31j4w6hx4sj2rx-wmfocus-1.0.2
checking for references to /build in /nix/store/bhff4if209zj680a6a31j4w6hx4sj2rx-wmfocus-1.0.2...
/nix/store/bhff4if209zj680a6a31j4w6hx4sj2rx-wmfocus-1.0.2
```
