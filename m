From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.BoltzTraP2: init at 18.9.1
Date: Mon, 15 Oct 2018 19:17:11 +0000
Message-ID: <48182.c429979605@nixpkgs.nixlore.dev>
In-Reply-To: <48182@nixpkgs.nixlore.dev>
References: <48182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48182#issuecomment-429979605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48182&attempt_id=8e51e954-da83-475e-bb9a-4e5659cf2595)

Attempted: python3Packages.boltztrap2

Partial log (click to expand)
```
/build/BoltzTraP2-18.9.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/f1qlk4zx1flimgwgfsxpis0lcm7b20j6-python3.6-BoltzTraP2-18.9.1
shrinking /nix/store/f1qlk4zx1flimgwgfsxpis0lcm7b20j6-python3.6-BoltzTraP2-18.9.1/lib/python3.6/site-packages/BoltzTraP2/sphere/frontend.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f1qlk4zx1flimgwgfsxpis0lcm7b20j6-python3.6-BoltzTraP2-18.9.1/lib  /nix/store/f1qlk4zx1flimgwgfsxpis0lcm7b20j6-python3.6-BoltzTraP2-18.9.1/bin
patching script interpreter paths in /nix/store/f1qlk4zx1flimgwgfsxpis0lcm7b20j6-python3.6-BoltzTraP2-18.9.1
checking for references to /build in /nix/store/f1qlk4zx1flimgwgfsxpis0lcm7b20j6-python3.6-BoltzTraP2-18.9.1...
wrapping `/nix/store/f1qlk4zx1flimgwgfsxpis0lcm7b20j6-python3.6-BoltzTraP2-18.9.1/bin/btp2'...
/nix/store/f1qlk4zx1flimgwgfsxpis0lcm7b20j6-python3.6-BoltzTraP2-18.9.1
```
