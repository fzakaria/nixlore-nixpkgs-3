From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubetail: init at 1.6.1
Date: Wed, 25 Jul 2018 04:34:27 +0000
Message-ID: <44062.c407630382@nixpkgs.nixlore.dev>
In-Reply-To: <44062@nixpkgs.nixlore.dev>
References: <44062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44062#issuecomment-407630382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44062&attempt_id=f55a9852-585c-48ae-94c9-951011684097)

Attempted: kubetail

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k107si5xf1dlbhxjg9xv97axqzmi004r-kubetail-1.6.1
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k107si5xf1dlbhxjg9xv97axqzmi004r-kubetail-1.6.1/bin
patching script interpreter paths in /nix/store/k107si5xf1dlbhxjg9xv97axqzmi004r-kubetail-1.6.1
/nix/store/k107si5xf1dlbhxjg9xv97axqzmi004r-kubetail-1.6.1/bin/kubetail: interpreter directive changed from "/bin/bash" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/k107si5xf1dlbhxjg9xv97axqzmi004r-kubetail-1.6.1...
/nix/store/k107si5xf1dlbhxjg9xv97axqzmi004r-kubetail-1.6.1
```
