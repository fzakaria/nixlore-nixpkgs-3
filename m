From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.4 -> 5.3.2
Date: Thu, 25 Oct 2018 16:40:57 +0000
Message-ID: <49111.c433122424@nixpkgs.nixlore.dev>
In-Reply-To: <49111@nixpkgs.nixlore.dev>
References: <49111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49111#issuecomment-433122424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49111&attempt_id=34ce7f9b-9b33-43c0-9c7a-43d34457c572)

Attempted: grafana

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7rfay54778109fbksllhc5i7zg82vrk3-grafana-5.3.2-bin
shrinking /nix/store/7rfay54778109fbksllhc5i7zg82vrk3-grafana-5.3.2-bin/bin/grafana-server
shrinking /nix/store/7rfay54778109fbksllhc5i7zg82vrk3-grafana-5.3.2-bin/bin/build
shrinking /nix/store/7rfay54778109fbksllhc5i7zg82vrk3-grafana-5.3.2-bin/bin/grafana-cli
shrinking /nix/store/7rfay54778109fbksllhc5i7zg82vrk3-grafana-5.3.2-bin/bin/release_publisher
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7rfay54778109fbksllhc5i7zg82vrk3-grafana-5.3.2-bin/bin
patching script interpreter paths in /nix/store/7rfay54778109fbksllhc5i7zg82vrk3-grafana-5.3.2-bin
checking for references to /build in /nix/store/7rfay54778109fbksllhc5i7zg82vrk3-grafana-5.3.2-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
```
