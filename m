From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.telethon: 1.9.0 -> 1.10.4
Date: Sun, 29 Sep 2019 10:03:58 +0000
Message-ID: <69922.r294676967@nixpkgs.nixlore.dev>
In-Reply-To: <69922@nixpkgs.nixlore.dev>
References: <69922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69922#pullrequestreview-294676967
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to cause a regression:
```
    ERROR: Could not find a version that satisfies the requirement telethon<1.10,>=1.9 (from mautrix-telegram==0.6.1) (from versions: none)
  ERROR: No matching distribution found for telethon<1.10,>=1.9 (from mautrix-telegram==0.6.1)
cannot build derivation '/nix/store/p90swc7s98lzpa5a8ingxnflbyf08ma7-env.drv': 1 dependencies couldn't be built
[2 built (1 failed), 11 copied (1.2 MiB), 0.4 MiB DL]
error: build of '/nix/store/p90swc7s98lzpa5a8ingxnflbyf08ma7-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/69922
1 package failed to build:
mautrix-telegram

1 package were build:
python37Packages.telethon
```
