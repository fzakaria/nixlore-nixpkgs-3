From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 22 Jun 2018 10:30:17 +0000
Message-ID: <41894.c399398848@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-399398848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41894&attempt_id=fac426b0-7c19-4bba-aeb1-1c2c119314ec)

Attempted: jrnl, pirate-get, python

Partial log (click to expand)
```
  /nix/store/j4f0np6hkd08729gv3fqszv31gign8c6-python3.6-pycryptodome-3.6.2.drv
  /nix/store/jwkygq48pw0285ixqj9c06yhjsngaw01-python3.6-pycrypto-3.6.2.drv
  /nix/store/d8hmm3035s5zhjl30v4p7r9b5813p618-python3.6-future-0.16.0.drv
  /nix/store/dipaqgkz42vnb8wfjkgidn87c2800010-python3.6-pytest-runner-4.2.drv
  /nix/store/yv9qd0hvs6wdqy8c9862dh8zxk143r8h-python3.6-parsedatetime-2.3.drv
  /nix/store/8l2d1yf514jmns0hvglvi5pys2ax86x0-jrnl-1.9.8.drv
  /nix/store/ycl7jbkn2k5awddgn7748a2na7fwlly6-python3.6-colorama-0.3.9.drv
  /nix/store/cpg79xgcc5hbjg5c4246k6p6l2h2h5fs-python3.6-veryprettytable-0.8.1.drv
  /nix/store/hqd54lkbaqzqxp3h6a4f5nrdhfh0w69c-pirate-get-0.3.1.drv
[31;1merror:[0m all build users are currently in use; consider creating additional users and adding them to the 'nixbld' group
```
