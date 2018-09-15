From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 15.2 -> 16.0
Date: Sat, 15 Sep 2018 00:26:05 +0000
Message-ID: <46567.c421516273@nixpkgs.nixlore.dev>
In-Reply-To: <46567@nixpkgs.nixlore.dev>
References: <46567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46567#issuecomment-421516273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46567&attempt_id=21c580be-80ce-4fd5-baaf-22c3f845a780)

Attempted: nano-wallet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s5yzwkpqfda3wjsjvxmx0w5i3y2677pd-nano-wallet-16.0
shrinking /nix/store/s5yzwkpqfda3wjsjvxmx0w5i3y2677pd-nano-wallet-16.0/bin/nano_wallet
shrinking /nix/store/s5yzwkpqfda3wjsjvxmx0w5i3y2677pd-nano-wallet-16.0/bin/rai_node
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s5yzwkpqfda3wjsjvxmx0w5i3y2677pd-nano-wallet-16.0/lib  /nix/store/s5yzwkpqfda3wjsjvxmx0w5i3y2677pd-nano-wallet-16.0/bin
patching script interpreter paths in /nix/store/s5yzwkpqfda3wjsjvxmx0w5i3y2677pd-nano-wallet-16.0
checking for references to /build in /nix/store/s5yzwkpqfda3wjsjvxmx0w5i3y2677pd-nano-wallet-16.0...
postPatchMkspecs
/nix/store/s5yzwkpqfda3wjsjvxmx0w5i3y2677pd-nano-wallet-16.0
```
