From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Automatic DNSSEC signatures & key schedule for nsd
Date: Sat, 21 Apr 2018 20:01:02 +0000
Message-ID: <31724.c383325823@nixpkgs.nixlore.dev>
In-Reply-To: <31724@nixpkgs.nixlore.dev>
References: <31724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31724#issuecomment-383325823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31724&attempt_id=6c820bc9-b63e-4098-beb4-39808f3264e8)

Attempted: bind

Partial log (click to expand)
```
gzipping man pages under /nix/store/dgn20vaqn7x3q60nsfslsbvl96qlmjij-bind-9.12.1-man/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/dgn20vaqn7x3q60nsfslsbvl96qlmjij-bind-9.12.1-man
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fhynj3wjyxm9a3pcd3dibb7dhcmpynin-bind-9.12.1-dnsutils/bin
patching script interpreter paths in /nix/store/fhynj3wjyxm9a3pcd3dibb7dhcmpynin-bind-9.12.1-dnsutils
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9fm3n129d73nfv4vd6r6rhj4idwx4v27-bind-9.12.1-host/bin
patching script interpreter paths in /nix/store/9fm3n129d73nfv4vd6r6rhj4idwx4v27-bind-9.12.1-host
/nix/store/z4agvvxrqjlf61abi6vm68n1mndbhw73-bind-9.12.1
```
