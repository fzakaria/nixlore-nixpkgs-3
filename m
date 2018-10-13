From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Monero for upcoming hard fork
Date: Sat, 13 Oct 2018 01:23:25 +0000
Message-ID: <48301.c429500021@nixpkgs.nixlore.dev>
In-Reply-To: <48301@nixpkgs.nixlore.dev>
References: <48301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48301#issuecomment-429500021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48301&attempt_id=0f0e3eaa-bfa7-4072-9306-57383ff82f57)

Attempted: monero, xmr-stak

Partial log (click to expand)
```
shrinking /nix/store/xqmk6xs5np2qzksxfabzw0ryasdayp0d-monero-0.13.0.2/bin/monero-blockchain-import
shrinking /nix/store/xqmk6xs5np2qzksxfabzw0ryasdayp0d-monero-0.13.0.2/bin/monerod
shrinking /nix/store/xqmk6xs5np2qzksxfabzw0ryasdayp0d-monero-0.13.0.2/bin/monero-gen-trusted-multisig
shrinking /nix/store/xqmk6xs5np2qzksxfabzw0ryasdayp0d-monero-0.13.0.2/bin/monero-wallet-cli
shrinking /nix/store/xqmk6xs5np2qzksxfabzw0ryasdayp0d-monero-0.13.0.2/bin/monero-wallet-rpc
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xqmk6xs5np2qzksxfabzw0ryasdayp0d-monero-0.13.0.2/lib  /nix/store/xqmk6xs5np2qzksxfabzw0ryasdayp0d-monero-0.13.0.2/bin
patching script interpreter paths in /nix/store/xqmk6xs5np2qzksxfabzw0ryasdayp0d-monero-0.13.0.2
checking for references to /build in /nix/store/xqmk6xs5np2qzksxfabzw0ryasdayp0d-monero-0.13.0.2...
error: build of '/nix/store/c2v8mn9agbqbl8wlinh0k28gx9yqsf9v-xmr-stak-2.5.0.drv' failed
```
