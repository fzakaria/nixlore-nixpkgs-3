From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: build with dns query support
Date: Sat, 19 May 2018 22:01:55 +0000
Message-ID: <40796.c390435590@nixpkgs.nixlore.dev>
In-Reply-To: <40796@nixpkgs.nixlore.dev>
References: <40796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40796#issuecomment-390435590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40796&attempt_id=4c264ede-92b0-476d-ae62-fcceaa1331cf)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/sflihhg8agynm8kpwj506g1697qrqn9k-pciutils-3.5.6/sbin/setpci
shrinking /nix/store/sflihhg8agynm8kpwj506g1697qrqn9k-pciutils-3.5.6/sbin/lspci
shrinking /nix/store/sflihhg8agynm8kpwj506g1697qrqn9k-pciutils-3.5.6/lib/libpci.so.3.5.6
gzipping man pages under /nix/store/sflihhg8agynm8kpwj506g1697qrqn9k-pciutils-3.5.6/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sflihhg8agynm8kpwj506g1697qrqn9k-pciutils-3.5.6/lib  /nix/store/sflihhg8agynm8kpwj506g1697qrqn9k-pciutils-3.5.6/sbin
patching script interpreter paths in /nix/store/sflihhg8agynm8kpwj506g1697qrqn9k-pciutils-3.5.6
checking for references to /build in /nix/store/sflihhg8agynm8kpwj506g1697qrqn9k-pciutils-3.5.6...
moving /nix/store/sflihhg8agynm8kpwj506g1697qrqn9k-pciutils-3.5.6/sbin/* to /nix/store/sflihhg8agynm8kpwj506g1697qrqn9k-pciutils-3.5.6/bin
/nix/store/sflihhg8agynm8kpwj506g1697qrqn9k-pciutils-3.5.6
```
