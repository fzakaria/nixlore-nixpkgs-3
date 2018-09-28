From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 4.2.2 -> 4.4.1
Date: Fri, 28 Sep 2018 09:12:19 +0000
Message-ID: <47391.c425374112@nixpkgs.nixlore.dev>
In-Reply-To: <47391@nixpkgs.nixlore.dev>
References: <47391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47391#issuecomment-425374112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47391&attempt_id=7ac2756b-6566-43e3-a342-f4a49b2c0cd2)

Attempted: octave

Partial log (click to expand)
```
shrinking /nix/store/m3b9y6lavs875nwjvdsd8f0124v1njf1-octave-4.4.1/bin/octave-config-4.4.1
shrinking /nix/store/m3b9y6lavs875nwjvdsd8f0124v1njf1-octave-4.4.1/bin/octave-cli-4.4.1
shrinking /nix/store/m3b9y6lavs875nwjvdsd8f0124v1njf1-octave-4.4.1/bin/octave-4.4.1
shrinking /nix/store/m3b9y6lavs875nwjvdsd8f0124v1njf1-octave-4.4.1/bin/mkoctfile-4.4.1
gzipping man pages under /nix/store/m3b9y6lavs875nwjvdsd8f0124v1njf1-octave-4.4.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m3b9y6lavs875nwjvdsd8f0124v1njf1-octave-4.4.1/lib  /nix/store/m3b9y6lavs875nwjvdsd8f0124v1njf1-octave-4.4.1/libexec  /nix/store/m3b9y6lavs875nwjvdsd8f0124v1njf1-octave-4.4.1/bin
patching script interpreter paths in /nix/store/m3b9y6lavs875nwjvdsd8f0124v1njf1-octave-4.4.1
checking for references to /build in /nix/store/m3b9y6lavs875nwjvdsd8f0124v1njf1-octave-4.4.1...
/nix/store/m3b9y6lavs875nwjvdsd8f0124v1njf1-octave-4.4.1
```
