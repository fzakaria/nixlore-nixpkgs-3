From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monero: fix daemon crash
Date: Wed, 09 May 2018 09:49:24 +0000
Message-ID: <40212.c387685680@nixpkgs.nixlore.dev>
In-Reply-To: <40212@nixpkgs.nixlore.dev>
References: <40212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40212#issuecomment-387685680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40212&attempt_id=185e0c4d-d7e6-451c-b553-bda5d8bd0bf4)

Attempted: monero

Partial log (click to expand)
```
shrinking /nix/store/26dhvzz3fbvbfql06ppxwj303hw9pha2-monero-0.12.0.0/bin/monerod
shrinking /nix/store/26dhvzz3fbvbfql06ppxwj303hw9pha2-monero-0.12.0.0/bin/monero-blockchain-import
shrinking /nix/store/26dhvzz3fbvbfql06ppxwj303hw9pha2-monero-0.12.0.0/bin/monero-blockchain-export
shrinking /nix/store/26dhvzz3fbvbfql06ppxwj303hw9pha2-monero-0.12.0.0/bin/monero-blockchain-blackball
shrinking /nix/store/26dhvzz3fbvbfql06ppxwj303hw9pha2-monero-0.12.0.0/bin/monero-blockchain-usage
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/26dhvzz3fbvbfql06ppxwj303hw9pha2-monero-0.12.0.0/lib  /nix/store/26dhvzz3fbvbfql06ppxwj303hw9pha2-monero-0.12.0.0/bin
patching script interpreter paths in /nix/store/26dhvzz3fbvbfql06ppxwj303hw9pha2-monero-0.12.0.0
checking for references to /build in /nix/store/26dhvzz3fbvbfql06ppxwj303hw9pha2-monero-0.12.0.0...
/nix/store/26dhvzz3fbvbfql06ppxwj303hw9pha2-monero-0.12.0.0
```
