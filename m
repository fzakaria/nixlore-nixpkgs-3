From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsibreak: init at 0.12.8
Date: Thu, 05 Apr 2018 12:51:45 +0000
Message-ID: <38340.c378925009@nixpkgs.nixlore.dev>
In-Reply-To: <38340@nixpkgs.nixlore.dev>
References: <38340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38340#issuecomment-378925009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38340&attempt_id=b0873332-c552-406f-96d9-12d3642168b6)

Attempted: rsibreak

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c7pmg2qflvh313k88ayv6i5zwwm9ygan-rsibreak-0.12.8
shrinking /nix/store/c7pmg2qflvh313k88ayv6i5zwwm9ygan-rsibreak-0.12.8/bin/rsibreak
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c7pmg2qflvh313k88ayv6i5zwwm9ygan-rsibreak-0.12.8/bin
patching script interpreter paths in /nix/store/c7pmg2qflvh313k88ayv6i5zwwm9ygan-rsibreak-0.12.8
checking for references to /tmp/nix-build-rsibreak-0.12.8.drv-0 in /nix/store/c7pmg2qflvh313k88ayv6i5zwwm9ygan-rsibreak-0.12.8...
postPatchMkspecs
postPatchMkspecs
```
