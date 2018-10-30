From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbpst: init at unstable-2018-01-11
Date: Tue, 30 Oct 2018 16:26:51 +0000
Message-ID: <49459.c434371717@nixpkgs.nixlore.dev>
In-Reply-To: <49459@nixpkgs.nixlore.dev>
References: <49459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49459#issuecomment-434371717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49459&attempt_id=f2f485c3-9873-41e1-b9b3-67a3c46e579b)

Attempted: pbpst

Partial log (click to expand)
```
install flags: SHELL=/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash install
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pw06ijgwcis4p2lhg8fhh7lz11i7p5p5-pbpst-unstable-2018-01-11
shrinking /nix/store/pw06ijgwcis4p2lhg8fhh7lz11i7p5p5-pbpst-unstable-2018-01-11/bin/pbpst
gzipping man pages under /nix/store/pw06ijgwcis4p2lhg8fhh7lz11i7p5p5-pbpst-unstable-2018-01-11/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pw06ijgwcis4p2lhg8fhh7lz11i7p5p5-pbpst-unstable-2018-01-11/bin
patching script interpreter paths in /nix/store/pw06ijgwcis4p2lhg8fhh7lz11i7p5p5-pbpst-unstable-2018-01-11
checking for references to /build in /nix/store/pw06ijgwcis4p2lhg8fhh7lz11i7p5p5-pbpst-unstable-2018-01-11...
/nix/store/pw06ijgwcis4p2lhg8fhh7lz11i7p5p5-pbpst-unstable-2018-01-11
```
