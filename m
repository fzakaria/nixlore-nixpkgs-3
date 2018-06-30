From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 12.1 -> 14.2
Date: Sat, 30 Jun 2018 12:38:01 +0000
Message-ID: <42803.c401538643@nixpkgs.nixlore.dev>
In-Reply-To: <42803@nixpkgs.nixlore.dev>
References: <42803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42803#issuecomment-401538643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42803&attempt_id=05541570-60a0-431e-bef6-2e1adbff1173)

Attempted: nano-wallet

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/zx4s8qmchcmxm5rg4py83jsf2aikmab8-nano-wallet-14.2
shrinking /nix/store/zx4s8qmchcmxm5rg4py83jsf2aikmab8-nano-wallet-14.2/bin/nano_wallet
shrinking /nix/store/zx4s8qmchcmxm5rg4py83jsf2aikmab8-nano-wallet-14.2/bin/rai_node
shrinking /nix/store/zx4s8qmchcmxm5rg4py83jsf2aikmab8-nano-wallet-14.2/lib/librai_lib.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zx4s8qmchcmxm5rg4py83jsf2aikmab8-nano-wallet-14.2/lib  /nix/store/zx4s8qmchcmxm5rg4py83jsf2aikmab8-nano-wallet-14.2/bin
patching script interpreter paths in /nix/store/zx4s8qmchcmxm5rg4py83jsf2aikmab8-nano-wallet-14.2
checking for references to /build in /nix/store/zx4s8qmchcmxm5rg4py83jsf2aikmab8-nano-wallet-14.2...
postPatchMkspecs
/nix/store/zx4s8qmchcmxm5rg4py83jsf2aikmab8-nano-wallet-14.2
```
