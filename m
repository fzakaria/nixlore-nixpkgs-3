From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.phc-intel: 0.4.0-rev24 -> 0.4.0-rev25
Date: Wed, 28 Mar 2018 20:35:42 +0000
Message-ID: <38016.c377027227@nixpkgs.nixlore.dev>
In-Reply-To: <38016@nixpkgs.nixlore.dev>
References: <38016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38016#issuecomment-377027227
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38016&attempt_id=1dd0f37d-2a93-498c-ac3f-0410cb23eca6)

Attempted: linuxPackages_latest.phc-intel

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2lgn6lxq064cbklrva5rig27909cc7zq-linux-phc-intel-0.4.0-rev25-4.15.13
shrinking /nix/store/2lgn6lxq064cbklrva5rig27909cc7zq-linux-phc-intel-0.4.0-rev25-4.15.13/lib/modules/4.15.13/extra/phc-intel.ko
wrong ELF type
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2lgn6lxq064cbklrva5rig27909cc7zq-linux-phc-intel-0.4.0-rev25-4.15.13/lib
patching script interpreter paths in /nix/store/2lgn6lxq064cbklrva5rig27909cc7zq-linux-phc-intel-0.4.0-rev25-4.15.13
checking for references to /build in /nix/store/2lgn6lxq064cbklrva5rig27909cc7zq-linux-phc-intel-0.4.0-rev25-4.15.13...
wrong ELF type
/nix/store/2lgn6lxq064cbklrva5rig27909cc7zq-linux-phc-intel-0.4.0-rev25-4.15.13
```
