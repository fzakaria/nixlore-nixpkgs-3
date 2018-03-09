From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tradcpp: 0.4 -> 0.5.2
Date: Fri, 09 Mar 2018 23:11:25 +0000
Message-ID: <36705.c371971736@nixpkgs.nixlore.dev>
In-Reply-To: <36705@nixpkgs.nixlore.dev>
References: <36705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36705#issuecomment-371971736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36705&attempt_id=04d37b84-f631-4d28-981c-1452235863ea)

Partial log (click to expand)
```
mkdir -p /nix/store/hghml428mhpqqvacqslxjr0pc0n2yj3z-tradcpp-0.5.2/share/man/man1
install tradcpp.1 /nix/store/hghml428mhpqqvacqslxjr0pc0n2yj3z-tradcpp-0.5.2/share/man/man1
mkdir -p /nix/store/hghml428mhpqqvacqslxjr0pc0n2yj3z-tradcpp-0.5.2/bin
install tradcpp /nix/store/hghml428mhpqqvacqslxjr0pc0n2yj3z-tradcpp-0.5.2/bin
post-installation fixup
gzipping man pages under /nix/store/hghml428mhpqqvacqslxjr0pc0n2yj3z-tradcpp-0.5.2/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hghml428mhpqqvacqslxjr0pc0n2yj3z-tradcpp-0.5.2/bin
patching script interpreter paths in /nix/store/hghml428mhpqqvacqslxjr0pc0n2yj3z-tradcpp-0.5.2
/nix/store/hghml428mhpqqvacqslxjr0pc0n2yj3z-tradcpp-0.5.2
```
