From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.3.2 -> 5.3.4
Date: Tue, 13 Nov 2018 14:06:41 +0000
Message-ID: <50311.c438277599@nixpkgs.nixlore.dev>
In-Reply-To: <50311@nixpkgs.nixlore.dev>
References: <50311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50311#issuecomment-438277599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50311&attempt_id=d6d2691e-62a5-480e-aa0f-b8d2c28ed33d)

Attempted: grafana

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5836d80vsfrk6zh3i7q4vwa11ib3b8c2-grafana-5.3.4-bin
shrinking /nix/store/5836d80vsfrk6zh3i7q4vwa11ib3b8c2-grafana-5.3.4-bin/bin/release_publisher
shrinking /nix/store/5836d80vsfrk6zh3i7q4vwa11ib3b8c2-grafana-5.3.4-bin/bin/build
shrinking /nix/store/5836d80vsfrk6zh3i7q4vwa11ib3b8c2-grafana-5.3.4-bin/bin/grafana-cli
shrinking /nix/store/5836d80vsfrk6zh3i7q4vwa11ib3b8c2-grafana-5.3.4-bin/bin/grafana-server
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5836d80vsfrk6zh3i7q4vwa11ib3b8c2-grafana-5.3.4-bin/bin
patching script interpreter paths in /nix/store/5836d80vsfrk6zh3i7q4vwa11ib3b8c2-grafana-5.3.4-bin
checking for references to /build in /nix/store/5836d80vsfrk6zh3i7q4vwa11ib3b8c2-grafana-5.3.4-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
```
