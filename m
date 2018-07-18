From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: 3.6.0 -> 3.6.1
Date: Wed, 18 Jul 2018 19:18:02 +0000
Message-ID: <43741.c406044166@nixpkgs.nixlore.dev>
In-Reply-To: <43741@nixpkgs.nixlore.dev>
References: <43741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43741#issuecomment-406044166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43741&attempt_id=18d99478-e80c-4a25-8ecb-40f2f171da6d)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/ahdsci33a0c0l50afamx1ab192pbj6qz-pciutils-3.6.1/lib/libpci.so.3.6.1
shrinking /nix/store/ahdsci33a0c0l50afamx1ab192pbj6qz-pciutils-3.6.1/sbin/setpci
shrinking /nix/store/ahdsci33a0c0l50afamx1ab192pbj6qz-pciutils-3.6.1/sbin/lspci
gzipping man pages under /nix/store/ahdsci33a0c0l50afamx1ab192pbj6qz-pciutils-3.6.1/share/man/
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ahdsci33a0c0l50afamx1ab192pbj6qz-pciutils-3.6.1/lib  /nix/store/ahdsci33a0c0l50afamx1ab192pbj6qz-pciutils-3.6.1/sbin
patching script interpreter paths in /nix/store/ahdsci33a0c0l50afamx1ab192pbj6qz-pciutils-3.6.1
checking for references to /build in /nix/store/ahdsci33a0c0l50afamx1ab192pbj6qz-pciutils-3.6.1...
moving /nix/store/ahdsci33a0c0l50afamx1ab192pbj6qz-pciutils-3.6.1/sbin/* to /nix/store/ahdsci33a0c0l50afamx1ab192pbj6qz-pciutils-3.6.1/bin
/nix/store/ahdsci33a0c0l50afamx1ab192pbj6qz-pciutils-3.6.1
```
