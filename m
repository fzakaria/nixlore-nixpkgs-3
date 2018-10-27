From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.1.3 -> 4.1.5
Date: Sat, 27 Oct 2018 17:08:59 +0000
Message-ID: <49276.c433638059@nixpkgs.nixlore.dev>
In-Reply-To: <49276@nixpkgs.nixlore.dev>
References: <49276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49276#issuecomment-433638059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49276&attempt_id=e6afdd18-b7bf-4b0d-8fb7-b7a48cc536f6)

Attempted: krita

Partial log (click to expand)
```
shrinking /nix/store/xscwxcv9gyshn7cvjv28gcnzaja551x1-krita-4.1.5/lib/libkritawidgets.so.17.0.0
shrinking /nix/store/xscwxcv9gyshn7cvjv28gcnzaja551x1-krita-4.1.5/lib/libkritawidgetutils.so.17.0.0
shrinking /nix/store/xscwxcv9gyshn7cvjv28gcnzaja551x1-krita-4.1.5/lib/libkritaplugin.so.17.0.0
shrinking /nix/store/xscwxcv9gyshn7cvjv28gcnzaja551x1-krita-4.1.5/lib/libkritaglobal.so.17.0.0
shrinking /nix/store/xscwxcv9gyshn7cvjv28gcnzaja551x1-krita-4.1.5/lib/libkritaversion.so.17.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xscwxcv9gyshn7cvjv28gcnzaja551x1-krita-4.1.5/lib  /nix/store/xscwxcv9gyshn7cvjv28gcnzaja551x1-krita-4.1.5/bin
patching script interpreter paths in /nix/store/xscwxcv9gyshn7cvjv28gcnzaja551x1-krita-4.1.5
checking for references to /build in /nix/store/xscwxcv9gyshn7cvjv28gcnzaja551x1-krita-4.1.5...
postPatchMkspecs
```
