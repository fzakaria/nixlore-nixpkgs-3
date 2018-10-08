From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickserve: init at 2018
Date: Mon, 08 Oct 2018 23:27:46 +0000
Message-ID: <48083.c428010824@nixpkgs.nixlore.dev>
In-Reply-To: <48083@nixpkgs.nixlore.dev>
References: <48083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48083#issuecomment-428010824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48083&attempt_id=a97bed74-b78e-4e30-bd1f-58e47ae49e21)

Attempted: quickserve

Partial log (click to expand)
```
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g6h07l0wvdrrs5qvygjjzsjj7q1srv5z-python3.6-threaded_servers/lib
patching script interpreter paths in /nix/store/g6h07l0wvdrrs5qvygjjzsjj7q1srv5z-python3.6-threaded_servers
checking for references to /build in /nix/store/g6h07l0wvdrrs5qvygjjzsjj7q1srv5z-python3.6-threaded_servers...
building '/nix/store/xv4jihf415ck63lh9apaidi32hfswi17-python3-3.6.6-env.drv'...
created 240 symlinks in user environment
building '/nix/store/ppbdqpx1dn3i0mwzgrp10q062ll4bl75-quickserve.drv'...
building '/nix/store/klx1lyjld2x3ksiqbm75v5yh27xjsqi0-quickserve.drv'...
building
/nix/store/b98zgwqxcwjxd2iwjyk98w5y3c6njivl-quickserve
```
