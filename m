From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: init at 12.1
Date: Sat, 05 May 2018 12:12:07 +0000
Message-ID: <39295.c386801260@nixpkgs.nixlore.dev>
In-Reply-To: <39295@nixpkgs.nixlore.dev>
References: <39295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39295#issuecomment-386801260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39295&attempt_id=9586991b-92e3-45a2-8d70-0416a503cfeb)

Attempted: nano-wallet

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6kcmfqkylxga47vy97mx99rylmwhdsji-nano-wallet-12.1
shrinking /nix/store/6kcmfqkylxga47vy97mx99rylmwhdsji-nano-wallet-12.1/bin/nano_wallet
shrinking /nix/store/6kcmfqkylxga47vy97mx99rylmwhdsji-nano-wallet-12.1/bin/rai_node
shrinking /nix/store/6kcmfqkylxga47vy97mx99rylmwhdsji-nano-wallet-12.1/lib/librai_lib.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6kcmfqkylxga47vy97mx99rylmwhdsji-nano-wallet-12.1/lib  /nix/store/6kcmfqkylxga47vy97mx99rylmwhdsji-nano-wallet-12.1/bin
patching script interpreter paths in /nix/store/6kcmfqkylxga47vy97mx99rylmwhdsji-nano-wallet-12.1
checking for references to /build in /nix/store/6kcmfqkylxga47vy97mx99rylmwhdsji-nano-wallet-12.1...
postPatchMkspecs
/nix/store/6kcmfqkylxga47vy97mx99rylmwhdsji-nano-wallet-12.1
```
