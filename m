From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BoltzTraP2: init at 18.9.1
Date: Mon, 15 Oct 2018 19:16:19 +0000
Message-ID: <48182.c429979357@nixpkgs.nixlore.dev>
In-Reply-To: <48182@nixpkgs.nixlore.dev>
References: <48182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48182#issuecomment-429979357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48182&attempt_id=13a810ff-af40-4a9c-9e5a-8299a09b90d0)

Attempted: python3Packages.boltztrap2

Partial log (click to expand)
```
/build/BoltzTraP2-18.9.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g61kcsx1kzwjd4psqqssnm8dczdzwsx6-python3.6-BoltzTraP2-18.9.1
shrinking /nix/store/g61kcsx1kzwjd4psqqssnm8dczdzwsx6-python3.6-BoltzTraP2-18.9.1/lib/python3.6/site-packages/BoltzTraP2/sphere/frontend.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g61kcsx1kzwjd4psqqssnm8dczdzwsx6-python3.6-BoltzTraP2-18.9.1/lib  /nix/store/g61kcsx1kzwjd4psqqssnm8dczdzwsx6-python3.6-BoltzTraP2-18.9.1/bin
patching script interpreter paths in /nix/store/g61kcsx1kzwjd4psqqssnm8dczdzwsx6-python3.6-BoltzTraP2-18.9.1
checking for references to /build in /nix/store/g61kcsx1kzwjd4psqqssnm8dczdzwsx6-python3.6-BoltzTraP2-18.9.1...
wrapping `/nix/store/g61kcsx1kzwjd4psqqssnm8dczdzwsx6-python3.6-BoltzTraP2-18.9.1/bin/btp2'...
/nix/store/g61kcsx1kzwjd4psqqssnm8dczdzwsx6-python3.6-BoltzTraP2-18.9.1
```
