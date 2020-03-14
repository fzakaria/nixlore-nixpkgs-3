From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torchvision: 0.2.1 -> 0.6.0
Date: Sat, 14 Mar 2020 22:43:27 +0000
Message-ID: <82000.c599143954@nixpkgs.nixlore.dev>
In-Reply-To: <82000@nixpkgs.nixlore.dev>
References: <82000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82000#issuecomment-599143954
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it's not compatible with master right now:
```
  ERROR: No matching distribution found for torch==1.4.0 (from torchvision==0.5.0)
cannot build derivation '/nix/store/6hjkr4xfr003j19kzwvirm81zg55h75r-python3.7-pywick-0.5.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rcsqinlp8q4dh73kj92fa555mx361v08-env.drv': 4 dependencies couldn't be built
[5 built (2 failed), 19 copied (39.4 MiB), 12.1 MiB DL]
error: build of '/nix/store/rcsqinlp8q4dh73kj92fa555mx361v08-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/82000
4 package failed to build:
python37Packages.pywick python37Packages.torchvision python38Packages.pywick python38Packages.torchvision
```
pytorch is still on 1.2.0
