From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lit: 0.6.0 -> 0.7.0
Date: Thu, 29 Nov 2018 15:00:43 +0000
Message-ID: <51231.c442864479@nixpkgs.nixlore.dev>
In-Reply-To: <51231@nixpkgs.nixlore.dev>
References: <51231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51231#issuecomment-442864479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51231&attempt_id=42555b51-98ed-4f24-9890-12ba79f0e019)

Attempted: lit

Partial log (click to expand)
```
Successfully installed lit-0.7.0
/build/lit-0.7.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2rpfyadvavgn60qbrpsv63kph1mwpgzb-lit-0.7.0
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2rpfyadvavgn60qbrpsv63kph1mwpgzb-lit-0.7.0/lib  /nix/store/2rpfyadvavgn60qbrpsv63kph1mwpgzb-lit-0.7.0/bin
patching script interpreter paths in /nix/store/2rpfyadvavgn60qbrpsv63kph1mwpgzb-lit-0.7.0
checking for references to /build in /nix/store/2rpfyadvavgn60qbrpsv63kph1mwpgzb-lit-0.7.0...
wrapping `/nix/store/2rpfyadvavgn60qbrpsv63kph1mwpgzb-lit-0.7.0/bin/lit'...
/nix/store/2rpfyadvavgn60qbrpsv63kph1mwpgzb-lit-0.7.0
```
