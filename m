From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 4.2.1 -> 4.2.2
Date: Tue, 20 Mar 2018 14:40:07 +0000
Message-ID: <37452.c374622119@nixpkgs.nixlore.dev>
In-Reply-To: <37452@nixpkgs.nixlore.dev>
References: <37452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37452#issuecomment-374622119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37452&attempt_id=9cf346da-ef31-41e6-8510-1995350311c6)

Attempted: octave

Partial log (click to expand)
```
shrinking /nix/store/s2c9yg1by7763hqkmi4l1165djfj73g1-octave-4.2.2/lib/octave/4.2.2/oct/x86_64-pc-linux-gnu/fftw.oct
shrinking /nix/store/s2c9yg1by7763hqkmi4l1165djfj73g1-octave-4.2.2/lib/octave/4.2.2/oct/x86_64-pc-linux-gnu/__delaunayn__.oct
shrinking /nix/store/s2c9yg1by7763hqkmi4l1165djfj73g1-octave-4.2.2/lib/octave/4.2.2/oct/x86_64-pc-linux-gnu/__voronoi__.oct
shrinking /nix/store/s2c9yg1by7763hqkmi4l1165djfj73g1-octave-4.2.2/lib/octave/4.2.2/oct/x86_64-pc-linux-gnu/convhulln.oct
gzipping man pages under /nix/store/s2c9yg1by7763hqkmi4l1165djfj73g1-octave-4.2.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s2c9yg1by7763hqkmi4l1165djfj73g1-octave-4.2.2/lib  /nix/store/s2c9yg1by7763hqkmi4l1165djfj73g1-octave-4.2.2/libexec  /nix/store/s2c9yg1by7763hqkmi4l1165djfj73g1-octave-4.2.2/bin
patching script interpreter paths in /nix/store/s2c9yg1by7763hqkmi4l1165djfj73g1-octave-4.2.2
checking for references to /tmp/nix-build-octave-4.2.2.drv-0 in /nix/store/s2c9yg1by7763hqkmi4l1165djfj73g1-octave-4.2.2...
/nix/store/s2c9yg1by7763hqkmi4l1165djfj73g1-octave-4.2.2
```
