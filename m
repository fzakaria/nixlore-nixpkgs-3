From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electrum and electron-cash: add support for btchip library
Date: Mon, 21 May 2018 11:32:21 +0000
Message-ID: <40816.c390629062@nixpkgs.nixlore.dev>
In-Reply-To: <40816@nixpkgs.nixlore.dev>
References: <40816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40816#issuecomment-390629062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40816&attempt_id=02257b60-584d-456f-823c-a64b2d601375)

Attempted: pythonPackages.btchip

Partial log (click to expand)
```
Installing collected packages: btchip-python
Successfully installed btchip-python-0.1.27
/build/btchip-python-0.1.27
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hx7jfmfa3r2v8x3fxwwf9gwjdsg11s47-python2.7-btchip-python-0.1.27
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hx7jfmfa3r2v8x3fxwwf9gwjdsg11s47-python2.7-btchip-python-0.1.27/lib
patching script interpreter paths in /nix/store/hx7jfmfa3r2v8x3fxwwf9gwjdsg11s47-python2.7-btchip-python-0.1.27
checking for references to /build in /nix/store/hx7jfmfa3r2v8x3fxwwf9gwjdsg11s47-python2.7-btchip-python-0.1.27...
/nix/store/hx7jfmfa3r2v8x3fxwwf9gwjdsg11s47-python2.7-btchip-python-0.1.27
```
