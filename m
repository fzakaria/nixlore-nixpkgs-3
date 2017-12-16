From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Sat, 16 Dec 2017 19:26:39 +0000
Message-ID: <32629.c352205549@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#issuecomment-352205549
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://hydra.nixos.org/eval/1418670?compare=trunk#tabs-new there are following outstanding darwin failures:

- [ ] https://nix-cache.s3.amazonaws.com/log/4qv3l3nzp9zhrqxzymxrn3ia97gnddyw-cabal-helper-0.7.3.0.drv
- [x] https://nix-cache.s3.amazonaws.com/log/xj3gw998scbjhnpla6wh0g9w95idkw7j-taffybar-with-packages.drv
- [x] https://nix-cache.s3.amazonaws.com/log/7vlcbyfhf4hbhqkgjcydxy2mym74mrnx-xmonad-with-packages.drv
