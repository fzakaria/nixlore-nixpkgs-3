From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caps: 0.9.24 -> 0.9.26
Date: Tue, 23 Oct 2018 17:43:35 +0000
Message-ID: <48889.c432347926@nixpkgs.nixlore.dev>
In-Reply-To: <48889@nixpkgs.nixlore.dev>
References: <48889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48889#issuecomment-432347926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48889&attempt_id=f037d1dc-b7bc-4f4d-9ecc-166b9f6c2f9c)

Attempted: caps

Partial log (click to expand)
```
install -d /nix/store/flpml07qhri5vw502541sjgzcl2cishh-caps-0.9.26/share/ladspa/rdf
install -m 644 caps.rdf /nix/store/flpml07qhri5vw502541sjgzcl2cishh-caps-0.9.26/share/ladspa/rdf
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/flpml07qhri5vw502541sjgzcl2cishh-caps-0.9.26
shrinking /nix/store/flpml07qhri5vw502541sjgzcl2cishh-caps-0.9.26/lib/ladspa/caps.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/flpml07qhri5vw502541sjgzcl2cishh-caps-0.9.26/lib
patching script interpreter paths in /nix/store/flpml07qhri5vw502541sjgzcl2cishh-caps-0.9.26
checking for references to /build in /nix/store/flpml07qhri5vw502541sjgzcl2cishh-caps-0.9.26...
/nix/store/flpml07qhri5vw502541sjgzcl2cishh-caps-0.9.26
```
