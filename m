From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero: fix daemon crash
Date: Wed, 09 May 2018 09:52:40 +0000
Message-ID: <40212.c387686571@nixpkgs.nixlore.dev>
In-Reply-To: <40212@nixpkgs.nixlore.dev>
References: <40212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40212#issuecomment-387686571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40212&attempt_id=0be2b2ba-af1b-428a-8ca4-c65bc32f9914)

Attempted: monero

Partial log (click to expand)
```
-- Installing: /nix/store/4qa063hdhlfkhji2vc0p32g6xq2bc59a-monero-0.12.0.0/bin/monerod
-- Installing: /nix/store/4qa063hdhlfkhji2vc0p32g6xq2bc59a-monero-0.12.0.0/bin/monero-blockchain-import
-- Installing: /nix/store/4qa063hdhlfkhji2vc0p32g6xq2bc59a-monero-0.12.0.0/bin/monero-blockchain-export
-- Installing: /nix/store/4qa063hdhlfkhji2vc0p32g6xq2bc59a-monero-0.12.0.0/bin/monero-blockchain-blackball
-- Installing: /nix/store/4qa063hdhlfkhji2vc0p32g6xq2bc59a-monero-0.12.0.0/bin/monero-blockchain-usage
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4qa063hdhlfkhji2vc0p32g6xq2bc59a-monero-0.12.0.0/lib  /nix/store/4qa063hdhlfkhji2vc0p32g6xq2bc59a-monero-0.12.0.0/bin
patching script interpreter paths in /nix/store/4qa063hdhlfkhji2vc0p32g6xq2bc59a-monero-0.12.0.0
/nix/store/4qa063hdhlfkhji2vc0p32g6xq2bc59a-monero-0.12.0.0
```
