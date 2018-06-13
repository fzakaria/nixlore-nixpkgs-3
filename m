From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngspice: Fix regression due to missing X libs
Date: Wed, 13 Jun 2018 11:39:46 +0000
Message-ID: <41890.c396907623@nixpkgs.nixlore.dev>
In-Reply-To: <41890@nixpkgs.nixlore.dev>
References: <41890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41890#issuecomment-396907623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41890&attempt_id=7d232dc9-d3dd-44ba-8377-af80c0d3fa07)

Attempted: ngspice

Partial log (click to expand)
```
shrinking /nix/store/d2ci5z4xi2i6khxggk7dacf4q7ypylna-ngspice-28/lib/ngspice/analog.cm
shrinking /nix/store/d2ci5z4xi2i6khxggk7dacf4q7ypylna-ngspice-28/lib/ngspice/digital.cm
shrinking /nix/store/d2ci5z4xi2i6khxggk7dacf4q7ypylna-ngspice-28/lib/ngspice/spice2poly.cm
shrinking /nix/store/d2ci5z4xi2i6khxggk7dacf4q7ypylna-ngspice-28/bin/ngspice
shrinking /nix/store/d2ci5z4xi2i6khxggk7dacf4q7ypylna-ngspice-28/bin/cmpp
gzipping man pages under /nix/store/d2ci5z4xi2i6khxggk7dacf4q7ypylna-ngspice-28/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d2ci5z4xi2i6khxggk7dacf4q7ypylna-ngspice-28/lib  /nix/store/d2ci5z4xi2i6khxggk7dacf4q7ypylna-ngspice-28/bin
patching script interpreter paths in /nix/store/d2ci5z4xi2i6khxggk7dacf4q7ypylna-ngspice-28
checking for references to /build in /nix/store/d2ci5z4xi2i6khxggk7dacf4q7ypylna-ngspice-28...
```
