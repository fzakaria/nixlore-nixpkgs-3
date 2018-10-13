From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.12 -> 0.19.0
Date: Sat, 13 Oct 2018 19:50:41 +0000
Message-ID: <42988.c429570257@nixpkgs.nixlore.dev>
In-Reply-To: <42988@nixpkgs.nixlore.dev>
References: <42988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42988#issuecomment-429570257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42988&attempt_id=a911d9f2-ebeb-42b5-a182-457367661709)

Attempted: krita

Partial log (click to expand)
```
shrinking /nix/store/a7vqypi6gy02pkx157n62nvlfpmlxdjw-krita-4.1.3/lib/libkritawidgets.so.17.0.0
shrinking /nix/store/a7vqypi6gy02pkx157n62nvlfpmlxdjw-krita-4.1.3/lib/libkritawidgetutils.so.17.0.0
shrinking /nix/store/a7vqypi6gy02pkx157n62nvlfpmlxdjw-krita-4.1.3/lib/libkritaplugin.so.17.0.0
shrinking /nix/store/a7vqypi6gy02pkx157n62nvlfpmlxdjw-krita-4.1.3/lib/libkritaglobal.so.17.0.0
shrinking /nix/store/a7vqypi6gy02pkx157n62nvlfpmlxdjw-krita-4.1.3/lib/libkritaversion.so.17.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a7vqypi6gy02pkx157n62nvlfpmlxdjw-krita-4.1.3/lib  /nix/store/a7vqypi6gy02pkx157n62nvlfpmlxdjw-krita-4.1.3/bin
patching script interpreter paths in /nix/store/a7vqypi6gy02pkx157n62nvlfpmlxdjw-krita-4.1.3
checking for references to /build in /nix/store/a7vqypi6gy02pkx157n62nvlfpmlxdjw-krita-4.1.3...
postPatchMkspecs
```
