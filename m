From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmateweather: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 15:10:25 +0000
Message-ID: <42241.c398434770@nixpkgs.nixlore.dev>
In-Reply-To: <42241@nixpkgs.nixlore.dev>
References: <42241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42241#issuecomment-398434770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42241&attempt_id=1399e2e0-65b1-4388-950b-8e88e52ff034)

Attempted: mate.libmateweather

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Removing /nix/store/h4792zpbkmkj75gzl056h8in9mwg651z-libmateweather-1.20.1/share/gtk-doc
rmdir: failed to remove '/nix/store/h4792zpbkmkj75gzl056h8in9mwg651z-libmateweather-1.20.1/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/h4792zpbkmkj75gzl056h8in9mwg651z-libmateweather-1.20.1
shrinking /nix/store/h4792zpbkmkj75gzl056h8in9mwg651z-libmateweather-1.20.1/lib/libmateweather.so.1.6.9
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h4792zpbkmkj75gzl056h8in9mwg651z-libmateweather-1.20.1/lib
patching script interpreter paths in /nix/store/h4792zpbkmkj75gzl056h8in9mwg651z-libmateweather-1.20.1
checking for references to /build in /nix/store/h4792zpbkmkj75gzl056h8in9mwg651z-libmateweather-1.20.1...
```
