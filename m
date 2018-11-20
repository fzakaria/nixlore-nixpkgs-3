From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: 16.2 -> 16.3
Date: Tue, 20 Nov 2018 06:21:34 +0000
Message-ID: <50829.c440158129@nixpkgs.nixlore.dev>
In-Reply-To: <50829@nixpkgs.nixlore.dev>
References: <50829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50829#issuecomment-440158129
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50829&attempt_id=37a69c0b-b29f-4e49-973a-e0a99e84bfe0)

Attempted: nano-wallet

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xs7wfbk5gr239lqzy3s8v7zwjyvl930y-nano-wallet-16.3
shrinking /nix/store/xs7wfbk5gr239lqzy3s8v7zwjyvl930y-nano-wallet-16.3/bin/rai_node
shrinking /nix/store/xs7wfbk5gr239lqzy3s8v7zwjyvl930y-nano-wallet-16.3/bin/nano_wallet
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xs7wfbk5gr239lqzy3s8v7zwjyvl930y-nano-wallet-16.3/lib  /nix/store/xs7wfbk5gr239lqzy3s8v7zwjyvl930y-nano-wallet-16.3/bin
patching script interpreter paths in /nix/store/xs7wfbk5gr239lqzy3s8v7zwjyvl930y-nano-wallet-16.3
checking for references to /build in /nix/store/xs7wfbk5gr239lqzy3s8v7zwjyvl930y-nano-wallet-16.3...
postPatchMkspecs
/nix/store/xs7wfbk5gr239lqzy3s8v7zwjyvl930y-nano-wallet-16.3
```
