From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 14.2 -> 15.2
Date: Sun, 26 Aug 2018 18:27:04 +0000
Message-ID: <45651.c416058710@nixpkgs.nixlore.dev>
In-Reply-To: <45651@nixpkgs.nixlore.dev>
References: <45651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45651#issuecomment-416058710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45651&attempt_id=9141ef3d-b6e3-407d-b93d-26dade8a7955)

Attempted: nano-wallet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/day17yfd8sdx99l46nnfw92jvih3fsf3-nano-wallet-15.2
shrinking /nix/store/day17yfd8sdx99l46nnfw92jvih3fsf3-nano-wallet-15.2/bin/rai_node
shrinking /nix/store/day17yfd8sdx99l46nnfw92jvih3fsf3-nano-wallet-15.2/bin/nano_wallet
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/day17yfd8sdx99l46nnfw92jvih3fsf3-nano-wallet-15.2/lib  /nix/store/day17yfd8sdx99l46nnfw92jvih3fsf3-nano-wallet-15.2/bin
patching script interpreter paths in /nix/store/day17yfd8sdx99l46nnfw92jvih3fsf3-nano-wallet-15.2
checking for references to /build in /nix/store/day17yfd8sdx99l46nnfw92jvih3fsf3-nano-wallet-15.2...
postPatchMkspecs
/nix/store/day17yfd8sdx99l46nnfw92jvih3fsf3-nano-wallet-15.2
```
