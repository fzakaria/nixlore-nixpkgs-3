From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amass: init at 2.8.3
Date: Sat, 17 Nov 2018 07:39:50 +0000
Message-ID: <50490.c439596463@nixpkgs.nixlore.dev>
In-Reply-To: <50490@nixpkgs.nixlore.dev>
References: <50490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50490#issuecomment-439596463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50490&attempt_id=00524967-dcf9-4d16-89f9-2cac1714e05c)

Attempted: amass

Partial log (click to expand)
```
shrinking /nix/store/zsd8l0pf1nrr16vl4k6l17778ysmxgyr-amass-2.8.0-bin/bin/amass.netdomains
shrinking /nix/store/zsd8l0pf1nrr16vl4k6l17778ysmxgyr-amass-2.8.0-bin/bin/amass
shrinking /nix/store/zsd8l0pf1nrr16vl4k6l17778ysmxgyr-amass-2.8.0-bin/bin/amass.db
shrinking /nix/store/zsd8l0pf1nrr16vl4k6l17778ysmxgyr-amass-2.8.0-bin/bin/amass.maltego
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zsd8l0pf1nrr16vl4k6l17778ysmxgyr-amass-2.8.0-bin/bin
patching script interpreter paths in /nix/store/zsd8l0pf1nrr16vl4k6l17778ysmxgyr-amass-2.8.0-bin
checking for references to /build in /nix/store/zsd8l0pf1nrr16vl4k6l17778ysmxgyr-amass-2.8.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/zsd8l0pf1nrr16vl4k6l17778ysmxgyr-amass-2.8.0-bin
```
