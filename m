From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.3.2 -> 5.3.4 (backport)
Date: Tue, 13 Nov 2018 15:04:27 +0000
Message-ID: <50312.c438298023@nixpkgs.nixlore.dev>
In-Reply-To: <50312@nixpkgs.nixlore.dev>
References: <50312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50312#issuecomment-438298023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50312&attempt_id=fc77d813-4ada-4891-ab47-c598ee7b9275)

Attempted: grafana

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lfkhs1lyk1c1dmyj7f5c3qnb5c0917zq-grafana-5.3.4-bin
shrinking /nix/store/lfkhs1lyk1c1dmyj7f5c3qnb5c0917zq-grafana-5.3.4-bin/bin/grafana-server
shrinking /nix/store/lfkhs1lyk1c1dmyj7f5c3qnb5c0917zq-grafana-5.3.4-bin/bin/build
shrinking /nix/store/lfkhs1lyk1c1dmyj7f5c3qnb5c0917zq-grafana-5.3.4-bin/bin/grafana-cli
shrinking /nix/store/lfkhs1lyk1c1dmyj7f5c3qnb5c0917zq-grafana-5.3.4-bin/bin/release_publisher
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lfkhs1lyk1c1dmyj7f5c3qnb5c0917zq-grafana-5.3.4-bin/bin
patching script interpreter paths in /nix/store/lfkhs1lyk1c1dmyj7f5c3qnb5c0917zq-grafana-5.3.4-bin
checking for references to /build in /nix/store/lfkhs1lyk1c1dmyj7f5c3qnb5c0917zq-grafana-5.3.4-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
```
