From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmateweather: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 07:12:00 +0000
Message-ID: <43191.c403267866@nixpkgs.nixlore.dev>
In-Reply-To: <43191@nixpkgs.nixlore.dev>
References: <43191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43191#issuecomment-403267866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43191&attempt_id=54fccee0-09be-4521-a044-9852ae1a97c4)

Attempted: mate.libmateweather

Partial log (click to expand)
```
post-installation fixup
Removing /nix/store/6hw43mx1pf18qhld9p574f99apmd9dhq-libmateweather-1.21.0/share/gtk-doc
rmdir: failed to remove '/nix/store/6hw43mx1pf18qhld9p574f99apmd9dhq-libmateweather-1.21.0/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/6hw43mx1pf18qhld9p574f99apmd9dhq-libmateweather-1.21.0
shrinking /nix/store/6hw43mx1pf18qhld9p574f99apmd9dhq-libmateweather-1.21.0/lib/libmateweather.so.1.6.9
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6hw43mx1pf18qhld9p574f99apmd9dhq-libmateweather-1.21.0/lib
patching script interpreter paths in /nix/store/6hw43mx1pf18qhld9p574f99apmd9dhq-libmateweather-1.21.0
checking for references to /build in /nix/store/6hw43mx1pf18qhld9p574f99apmd9dhq-libmateweather-1.21.0...
/nix/store/6hw43mx1pf18qhld9p574f99apmd9dhq-libmateweather-1.21.0
```
