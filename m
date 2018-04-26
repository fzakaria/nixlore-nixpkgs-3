From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pkgconfig: 1.1.0 -> 1.3.1
Date: Thu, 26 Apr 2018 15:56:42 +0000
Message-ID: <36434.c384694317@nixpkgs.nixlore.dev>
In-Reply-To: <36434@nixpkgs.nixlore.dev>
References: <36434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36434#issuecomment-384694317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36434&attempt_id=893c1667-906b-452d-8f80-e84ff24c15af)

Attempted: python2.pkgs.pkgconfig, python3.pkgs.pkgconfig

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w3hwsnlxi4a7lq5xrp9qmz3gd41zsixx-python3.6-bootstrapped-pip-9.0.3
strip is /nix/store/i3k26ygq416sr5ng9f87041f3zcid9di-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w3hwsnlxi4a7lq5xrp9qmz3gd41zsixx-python3.6-bootstrapped-pip-9.0.3/lib  /nix/store/w3hwsnlxi4a7lq5xrp9qmz3gd41zsixx-python3.6-bootstrapped-pip-9.0.3/bin
patching script interpreter paths in /nix/store/w3hwsnlxi4a7lq5xrp9qmz3gd41zsixx-python3.6-bootstrapped-pip-9.0.3
checking for references to /build in /nix/store/w3hwsnlxi4a7lq5xrp9qmz3gd41zsixx-python3.6-bootstrapped-pip-9.0.3...
/nix/store/6dkzj9ww15x1ycfnnm8dxl5w2pdmrn3w-python2.7-pkgconfig-1.3.1
/nix/store/acq3flni71vmllb06z187yr17iqg40hh-python3.6-pkgconfig-1.3.1
```
