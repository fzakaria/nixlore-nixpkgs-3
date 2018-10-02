From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 16.0 -> 16.1
Date: Tue, 02 Oct 2018 16:53:08 +0000
Message-ID: <47667.c426348884@nixpkgs.nixlore.dev>
In-Reply-To: <47667@nixpkgs.nixlore.dev>
References: <47667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47667#issuecomment-426348884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47667&attempt_id=b031e560-aed9-4949-97ff-a6b8cdf04a9a)

Attempted: nano-wallet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jbyq570wyfbdrdg5m8rqfgrcyhdlsqk7-nano-wallet-16.1
shrinking /nix/store/jbyq570wyfbdrdg5m8rqfgrcyhdlsqk7-nano-wallet-16.1/bin/rai_node
shrinking /nix/store/jbyq570wyfbdrdg5m8rqfgrcyhdlsqk7-nano-wallet-16.1/bin/nano_wallet
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jbyq570wyfbdrdg5m8rqfgrcyhdlsqk7-nano-wallet-16.1/lib  /nix/store/jbyq570wyfbdrdg5m8rqfgrcyhdlsqk7-nano-wallet-16.1/bin
patching script interpreter paths in /nix/store/jbyq570wyfbdrdg5m8rqfgrcyhdlsqk7-nano-wallet-16.1
checking for references to /build in /nix/store/jbyq570wyfbdrdg5m8rqfgrcyhdlsqk7-nano-wallet-16.1...
postPatchMkspecs
/nix/store/jbyq570wyfbdrdg5m8rqfgrcyhdlsqk7-nano-wallet-16.1
```
