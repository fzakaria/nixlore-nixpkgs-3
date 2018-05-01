From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-surfboard-exporter: init at 2.0.0
Date: Tue, 01 May 2018 21:05:33 +0000
Message-ID: <31645.c385790159@nixpkgs.nixlore.dev>
In-Reply-To: <31645@nixpkgs.nixlore.dev>
References: <31645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31645#issuecomment-385790159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31645&attempt_id=fc38a883-6f8a-4e9e-9b8f-b43eb4944267)

Attempted: prometheus-surfboard-exporter

Partial log (click to expand)
```
/private/tmp/nix-build-surfboard_exporter-2.0.0.drv-0/go /private/tmp/nix-build-surfboard_exporter-2.0.0.drv-0
/private/tmp/nix-build-surfboard_exporter-2.0.0.drv-0
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zbix4n1ipswnya1l7shp67r0d9ipwq53-surfboard_exporter-2.0.0-bin/bin
patching script interpreter paths in /nix/store/zbix4n1ipswnya1l7shp67r0d9ipwq53-surfboard_exporter-2.0.0-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/qy8ck7rf6prk1zc98p04c1naill576xc-surfboard_exporter-2.0.0
/nix/store/qy8ck7rf6prk1zc98p04c1naill576xc-surfboard_exporter-2.0.0/share/go/src/github.com/ipstatic/surfboard_exporter/after_success.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/zbix4n1ipswnya1l7shp67r0d9ipwq53-surfboard_exporter-2.0.0-bin
```
