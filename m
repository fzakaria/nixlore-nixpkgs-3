From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yi: fix build
Date: Thu, 09 Aug 2018 18:44:21 +0000
Message-ID: <44830.c411857629@nixpkgs.nixlore.dev>
In-Reply-To: <44830@nixpkgs.nixlore.dev>
References: <44830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44830#issuecomment-411857629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44830&attempt_id=e3411859-67ee-4f67-9eb7-14802e9f5d98)

Attempted: yi

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/q311d1mklzrr7zzax5jl97bxc2m0dwxn-yi-0.18.0/bin 
patching script interpreter paths in /nix/store/q311d1mklzrr7zzax5jl97bxc2m0dwxn-yi-0.18.0
checking for references to /tmp/nix-build-yi-0.18.0.drv-0 in /nix/store/q311d1mklzrr7zzax5jl97bxc2m0dwxn-yi-0.18.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/0zfib5fdgz8zm9hlppsxcikdr6hsbv1n-yi-0.18.0-doc
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/0zfib5fdgz8zm9hlppsxcikdr6hsbv1n-yi-0.18.0-doc
checking for references to /tmp/nix-build-yi-0.18.0.drv-0 in /nix/store/0zfib5fdgz8zm9hlppsxcikdr6hsbv1n-yi-0.18.0-doc...
building path(s) ‘/nix/store/i3zsc1fr1z9ywyk4bk05gyyfm4afqww9-ghc-8.4.3-with-packages’
building path(s) ‘/nix/store/z30k5565aid37p6lfyl77zk3bb3v3hc5-yi-custom-0.0.0.1’
/nix/store/z30k5565aid37p6lfyl77zk3bb3v3hc5-yi-custom-0.0.0.1
```
