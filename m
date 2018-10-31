From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.atomman: init at 1.2.3
Date: Wed, 31 Oct 2018 16:21:25 +0000
Message-ID: <48183.c434752319@nixpkgs.nixlore.dev>
In-Reply-To: <48183@nixpkgs.nixlore.dev>
References: <48183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48183#issuecomment-434752319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48183&attempt_id=e22835e1-4b7a-48ec-93c4-827a2346f80c)

Attempted: python2.pkgs.atomman, python3.pkgs.atomman

Partial log (click to expand)
```
/build/atomman-1.2.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sqfhz8pq0rm59mwfhh30xgm6kjrrvmmm-python3.6-atomman-1.2.3
shrinking /nix/store/sqfhz8pq0rm59mwfhh30xgm6kjrrvmmm-python3.6-atomman-1.2.3/lib/python3.6/site-packages/atomman/core/cythonized.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sqfhz8pq0rm59mwfhh30xgm6kjrrvmmm-python3.6-atomman-1.2.3/lib
patching script interpreter paths in /nix/store/sqfhz8pq0rm59mwfhh30xgm6kjrrvmmm-python3.6-atomman-1.2.3
checking for references to /build in /nix/store/sqfhz8pq0rm59mwfhh30xgm6kjrrvmmm-python3.6-atomman-1.2.3...
/nix/store/p6p4cy0d7vwp4qdqfsmmicv6mi2x1xns-python2.7-atomman-1.2.3
/nix/store/sqfhz8pq0rm59mwfhh30xgm6kjrrvmmm-python3.6-atomman-1.2.3
```
