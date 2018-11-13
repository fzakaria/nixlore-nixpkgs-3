From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.3.2 -> 5.3.4
Date: Tue, 13 Nov 2018 14:03:20 +0000
Message-ID: <50311.c438276440@nixpkgs.nixlore.dev>
In-Reply-To: <50311@nixpkgs.nixlore.dev>
References: <50311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50311#issuecomment-438276440
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50311&attempt_id=156055d0-fe7c-4d31-81e9-e3d20bc1f2a5)

Attempted: grafana

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dbn76838ghkmdgnhcff2q6n7q5261f78-grafana-5.3.4-bin
shrinking /nix/store/dbn76838ghkmdgnhcff2q6n7q5261f78-grafana-5.3.4-bin/bin/build
shrinking /nix/store/dbn76838ghkmdgnhcff2q6n7q5261f78-grafana-5.3.4-bin/bin/grafana-cli
shrinking /nix/store/dbn76838ghkmdgnhcff2q6n7q5261f78-grafana-5.3.4-bin/bin/grafana-server
shrinking /nix/store/dbn76838ghkmdgnhcff2q6n7q5261f78-grafana-5.3.4-bin/bin/release_publisher
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dbn76838ghkmdgnhcff2q6n7q5261f78-grafana-5.3.4-bin/bin
patching script interpreter paths in /nix/store/dbn76838ghkmdgnhcff2q6n7q5261f78-grafana-5.3.4-bin
checking for references to /build in /nix/store/dbn76838ghkmdgnhcff2q6n7q5261f78-grafana-5.3.4-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
```
