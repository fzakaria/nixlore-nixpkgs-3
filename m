From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: 4.1.3 -> 4.1.5
Date: Sat, 27 Oct 2018 16:49:19 +0000
Message-ID: <49276.c433636527@nixpkgs.nixlore.dev>
In-Reply-To: <49276@nixpkgs.nixlore.dev>
References: <49276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49276#issuecomment-433636527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49276&attempt_id=7cc38406-773c-4309-85b6-2db55f39a600)

Attempted: krita

Partial log (click to expand)
```
shrinking /nix/store/0hypjfjaxvs7ym26n7gy3nfyqaiz08l8-krita-4.1.5/lib/libkritaodf.so.17.0.0
shrinking /nix/store/0hypjfjaxvs7ym26n7gy3nfyqaiz08l8-krita-4.1.5/lib/libkritaversion.so.17.0.0
shrinking /nix/store/0hypjfjaxvs7ym26n7gy3nfyqaiz08l8-krita-4.1.5/lib/libkritawidgetutils.so.17.0.0
shrinking /nix/store/0hypjfjaxvs7ym26n7gy3nfyqaiz08l8-krita-4.1.5/lib/libkritacolord.so.17.0.0
shrinking /nix/store/0hypjfjaxvs7ym26n7gy3nfyqaiz08l8-krita-4.1.5/lib/libkritaimage.so.17.0.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0hypjfjaxvs7ym26n7gy3nfyqaiz08l8-krita-4.1.5/lib  /nix/store/0hypjfjaxvs7ym26n7gy3nfyqaiz08l8-krita-4.1.5/bin
patching script interpreter paths in /nix/store/0hypjfjaxvs7ym26n7gy3nfyqaiz08l8-krita-4.1.5
checking for references to /build in /nix/store/0hypjfjaxvs7ym26n7gy3nfyqaiz08l8-krita-4.1.5...
postPatchMkspecs
```
