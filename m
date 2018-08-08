From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sortedcontainers: 1.5.7 -> 2.0.4
Date: Wed, 08 Aug 2018 12:48:16 +0000
Message-ID: <44653.c411393078@nixpkgs.nixlore.dev>
In-Reply-To: <44653@nixpkgs.nixlore.dev>
References: <44653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44653#issuecomment-411393078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44653&attempt_id=0a0b5306-b1d6-4295-92eb-f234f7ba0a8e)

Attempted: python2.pkgs.sortedcontainers, python3.pkgs.sortedcontainers

Partial log (click to expand)
```
Successfully installed sortedcontainers-2.0.4
/build/sortedcontainers-2.0.4
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lk6fqf1pjb8fgmydpqcnz8zxwkw2xbi9-python3.6-sortedcontainers-2.0.4
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lk6fqf1pjb8fgmydpqcnz8zxwkw2xbi9-python3.6-sortedcontainers-2.0.4/lib
patching script interpreter paths in /nix/store/lk6fqf1pjb8fgmydpqcnz8zxwkw2xbi9-python3.6-sortedcontainers-2.0.4
checking for references to /build in /nix/store/lk6fqf1pjb8fgmydpqcnz8zxwkw2xbi9-python3.6-sortedcontainers-2.0.4...
/nix/store/bl1gm6fw0ix0agc5xq3j965jbxyla4vv-python2.7-sortedcontainers-2.0.4
/nix/store/lk6fqf1pjb8fgmydpqcnz8zxwkw2xbi9-python3.6-sortedcontainers-2.0.4
```
