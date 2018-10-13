From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Monero for upcoming hard fork
Date: Sat, 13 Oct 2018 01:28:45 +0000
Message-ID: <48301.c429500390@nixpkgs.nixlore.dev>
In-Reply-To: <48301@nixpkgs.nixlore.dev>
References: <48301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48301#issuecomment-429500390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48301&attempt_id=8aaccced-b4d7-4b5c-96ce-96c5a8ba2607)

Attempted: monero

The following builds were skipped because they don't evaluate on x86_64-darwin: xmr-stak

Partial log (click to expand)
```
-- Installing: /nix/store/kd3p1pmghg7zfcs4z6dk5sgcnzhrx47l-monero-0.13.0.2/bin/monero-blockchain-export
-- Installing: /nix/store/kd3p1pmghg7zfcs4z6dk5sgcnzhrx47l-monero-0.13.0.2/bin/monero-blockchain-blackball
-- Installing: /nix/store/kd3p1pmghg7zfcs4z6dk5sgcnzhrx47l-monero-0.13.0.2/bin/monero-blockchain-usage
-- Installing: /nix/store/kd3p1pmghg7zfcs4z6dk5sgcnzhrx47l-monero-0.13.0.2/bin/monero-blockchain-ancestry
-- Installing: /nix/store/kd3p1pmghg7zfcs4z6dk5sgcnzhrx47l-monero-0.13.0.2/bin/monero-blockchain-depth
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kd3p1pmghg7zfcs4z6dk5sgcnzhrx47l-monero-0.13.0.2/lib  /nix/store/kd3p1pmghg7zfcs4z6dk5sgcnzhrx47l-monero-0.13.0.2/bin
patching script interpreter paths in /nix/store/kd3p1pmghg7zfcs4z6dk5sgcnzhrx47l-monero-0.13.0.2
/nix/store/kd3p1pmghg7zfcs4z6dk5sgcnzhrx47l-monero-0.13.0.2
```
