From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngspice: 28 -> 29
Date: Fri, 09 Nov 2018 14:36:56 +0000
Message-ID: <50024.c437377921@nixpkgs.nixlore.dev>
In-Reply-To: <50024@nixpkgs.nixlore.dev>
References: <50024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50024#issuecomment-437377921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50024&attempt_id=4eea4c60-a644-4ea0-b0f7-3222952321bf)

Attempted: ngspice

Partial log (click to expand)
```
shrinking /nix/store/lawr01kx2gaxwv58r7c3sjplqw9nvcw4-ngspice-29/lib/ngspice/analog.cm
shrinking /nix/store/lawr01kx2gaxwv58r7c3sjplqw9nvcw4-ngspice-29/lib/ngspice/digital.cm
shrinking /nix/store/lawr01kx2gaxwv58r7c3sjplqw9nvcw4-ngspice-29/lib/ngspice/spice2poly.cm
shrinking /nix/store/lawr01kx2gaxwv58r7c3sjplqw9nvcw4-ngspice-29/bin/ngspice
shrinking /nix/store/lawr01kx2gaxwv58r7c3sjplqw9nvcw4-ngspice-29/bin/cmpp
gzipping man pages under /nix/store/lawr01kx2gaxwv58r7c3sjplqw9nvcw4-ngspice-29/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lawr01kx2gaxwv58r7c3sjplqw9nvcw4-ngspice-29/lib  /nix/store/lawr01kx2gaxwv58r7c3sjplqw9nvcw4-ngspice-29/bin
patching script interpreter paths in /nix/store/lawr01kx2gaxwv58r7c3sjplqw9nvcw4-ngspice-29
checking for references to /build in /nix/store/lawr01kx2gaxwv58r7c3sjplqw9nvcw4-ngspice-29...
```
