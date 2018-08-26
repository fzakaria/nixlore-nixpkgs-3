From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 14.2 -> 15.2
Date: Sun, 26 Aug 2018 18:57:50 +0000
Message-ID: <45651.c416060628@nixpkgs.nixlore.dev>
In-Reply-To: <45651@nixpkgs.nixlore.dev>
References: <45651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45651#issuecomment-416060628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45651&attempt_id=0217f9bd-af25-4c03-9188-ef7a11cc0da5)

Attempted: nano-wallet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jd8v37sq8ynlx5ni7k1chd75khk48rsi-nano-wallet-15.2
shrinking /nix/store/jd8v37sq8ynlx5ni7k1chd75khk48rsi-nano-wallet-15.2/bin/rai_node
shrinking /nix/store/jd8v37sq8ynlx5ni7k1chd75khk48rsi-nano-wallet-15.2/bin/nano_wallet
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jd8v37sq8ynlx5ni7k1chd75khk48rsi-nano-wallet-15.2/lib  /nix/store/jd8v37sq8ynlx5ni7k1chd75khk48rsi-nano-wallet-15.2/bin
patching script interpreter paths in /nix/store/jd8v37sq8ynlx5ni7k1chd75khk48rsi-nano-wallet-15.2
checking for references to /build in /nix/store/jd8v37sq8ynlx5ni7k1chd75khk48rsi-nano-wallet-15.2...
postPatchMkspecs
/nix/store/jd8v37sq8ynlx5ni7k1chd75khk48rsi-nano-wallet-15.2
```
