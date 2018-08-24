From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flightgear: 2017.3.1 -> 2018.2.2
Date: Fri, 24 Aug 2018 23:22:11 +0000
Message-ID: <45487.c415906841@nixpkgs.nixlore.dev>
In-Reply-To: <45487@nixpkgs.nixlore.dev>
References: <45487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45487#issuecomment-415906841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45487&attempt_id=0e1bab9c-fa2d-4164-8170-8a9dbb10c314)

Attempted: simgear, flightgear

Partial log (click to expand)
```
shrinking /nix/store/r0p39k68grim9lrh9ha8q4ddq7w9inh4-flightgear-2018.2.2/bin/.MIDGsmooth-wrapped
shrinking /nix/store/r0p39k68grim9lrh9ha8q4ddq7w9inh4-flightgear-2018.2.2/bin/.yasim-wrapped
gzipping man pages under /nix/store/r0p39k68grim9lrh9ha8q4ddq7w9inh4-flightgear-2018.2.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r0p39k68grim9lrh9ha8q4ddq7w9inh4-flightgear-2018.2.2/bin
patching script interpreter paths in /nix/store/r0p39k68grim9lrh9ha8q4ddq7w9inh4-flightgear-2018.2.2
checking for references to /build in /nix/store/r0p39k68grim9lrh9ha8q4ddq7w9inh4-flightgear-2018.2.2...
postPatchMkspecs
/nix/store/88bgkshdpw3546sfmx82qbnbhdbvcjds-simgear-2018.2.2
/nix/store/r0p39k68grim9lrh9ha8q4ddq7w9inh4-flightgear-2018.2.2
```
