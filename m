From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: init at 12.1
Date: Sat, 05 May 2018 12:43:17 +0000
Message-ID: <39295.c386803128@nixpkgs.nixlore.dev>
In-Reply-To: <39295@nixpkgs.nixlore.dev>
References: <39295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39295#issuecomment-386803128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39295&attempt_id=f4a7eff5-e1bd-425e-86bc-af63bd51b8b7)

Attempted: nano-wallet

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wjryyibr7pjfq3h6h6pck3gzbjgmnzxs-nano-wallet-12.1
shrinking /nix/store/wjryyibr7pjfq3h6h6pck3gzbjgmnzxs-nano-wallet-12.1/lib/librai_lib.so
shrinking /nix/store/wjryyibr7pjfq3h6h6pck3gzbjgmnzxs-nano-wallet-12.1/bin/rai_node
shrinking /nix/store/wjryyibr7pjfq3h6h6pck3gzbjgmnzxs-nano-wallet-12.1/bin/nano_wallet
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wjryyibr7pjfq3h6h6pck3gzbjgmnzxs-nano-wallet-12.1/lib  /nix/store/wjryyibr7pjfq3h6h6pck3gzbjgmnzxs-nano-wallet-12.1/bin
patching script interpreter paths in /nix/store/wjryyibr7pjfq3h6h6pck3gzbjgmnzxs-nano-wallet-12.1
checking for references to /build in /nix/store/wjryyibr7pjfq3h6h6pck3gzbjgmnzxs-nano-wallet-12.1...
postPatchMkspecs
/nix/store/wjryyibr7pjfq3h6h6pck3gzbjgmnzxs-nano-wallet-12.1
```
