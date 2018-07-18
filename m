From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.1.0 -> 4.1.1
Date: Wed, 18 Jul 2018 21:12:21 +0000
Message-ID: <43767.c406075999@nixpkgs.nixlore.dev>
In-Reply-To: <43767@nixpkgs.nixlore.dev>
References: <43767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43767#issuecomment-406075999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43767&attempt_id=47c753f0-9742-4045-95e2-f9e6d003ae79)

Attempted: krita

Partial log (click to expand)
```
shrinking /nix/store/c88hap9dxwzpd707aq3k1cdzvfmmixlw-krita-4.1.1/lib/libkritaodf.so.17.0.0
shrinking /nix/store/c88hap9dxwzpd707aq3k1cdzvfmmixlw-krita-4.1.1/lib/libkritaversion.so.17.0.0
shrinking /nix/store/c88hap9dxwzpd707aq3k1cdzvfmmixlw-krita-4.1.1/lib/libkritawidgetutils.so.17.0.0
shrinking /nix/store/c88hap9dxwzpd707aq3k1cdzvfmmixlw-krita-4.1.1/lib/libkritacolord.so.17.0.0
shrinking /nix/store/c88hap9dxwzpd707aq3k1cdzvfmmixlw-krita-4.1.1/lib/libkritaimage.so.17.0.0
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c88hap9dxwzpd707aq3k1cdzvfmmixlw-krita-4.1.1/lib  /nix/store/c88hap9dxwzpd707aq3k1cdzvfmmixlw-krita-4.1.1/bin
patching script interpreter paths in /nix/store/c88hap9dxwzpd707aq3k1cdzvfmmixlw-krita-4.1.1
checking for references to /build in /nix/store/c88hap9dxwzpd707aq3k1cdzvfmmixlw-krita-4.1.1...
postPatchMkspecs
```
