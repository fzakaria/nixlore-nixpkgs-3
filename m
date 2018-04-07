From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ewmh: init at 0.1.6
Date: Sat, 07 Apr 2018 10:06:51 +0000
Message-ID: <38532.c379458488@nixpkgs.nixlore.dev>
In-Reply-To: <38532@nixpkgs.nixlore.dev>
References: <38532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38532#issuecomment-379458488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38532&attempt_id=a583d17b-cdbf-4fa5-9160-a37637abc3cc)

Attempted: python2.pkgs.ewmh, python3.pkgs.ewmh

Partial log (click to expand)
```
Successfully installed ewmh-0.1.6
/tmp/nix-build-python2.7-ewmh-0.1.6.drv-0/ewmh-0.1.6
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5w6by7hwyyck70bcn2qnwrwp9qgpjpfd-python2.7-ewmh-0.1.6
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5w6by7hwyyck70bcn2qnwrwp9qgpjpfd-python2.7-ewmh-0.1.6/lib
patching script interpreter paths in /nix/store/5w6by7hwyyck70bcn2qnwrwp9qgpjpfd-python2.7-ewmh-0.1.6
checking for references to /tmp/nix-build-python2.7-ewmh-0.1.6.drv-0 in /nix/store/5w6by7hwyyck70bcn2qnwrwp9qgpjpfd-python2.7-ewmh-0.1.6...
/nix/store/5w6by7hwyyck70bcn2qnwrwp9qgpjpfd-python2.7-ewmh-0.1.6
/nix/store/cnjnmvmqag1p26knw8m4svcm1slq8qx9-python3.6-ewmh-0.1.6
```
