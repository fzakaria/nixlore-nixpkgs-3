From: "Th0rgal" <Th0rgal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discordpy package broken
Date: Fri, 10 Jan 2020 19:03:59 +0000
Message-ID: <77457.c573164921@nixpkgs.nixlore.dev>
In-Reply-To: <77457@nixpkgs.nixlore.dev>
References: <77457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77457#issuecomment-573164921
X-GitHub-Login: Th0rgal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work for you if you install if you set a `NIXPKGS_ALLOW_BROKEN` environment variable to `1` when installing?

No here is what I get:
```
Collecting websockets<4.0,>=3.1 (from discord.py==0.16.12)
  ERROR: Could not find a version that satisfies the requirement websockets<4.0,>=3.1 (from discord.py==0.16.12) (from versions: none)
ERROR: No matching distribution found for websockets<4.0,>=3.1 (from discord.py==0.16.12)
builder for '/nix/store/w5v08mhxysv1ig49dcwhpk9cg06igsv6-python3.7-discord.py-0.16.12.drv' failed with exit code 1
cannot build derivation '/nix/store/ns8zayqbwqv279s0xs08g8444c4m980n-python3-3.7.5-env.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bggj93iymvfpyfix39d34wpkf4wpllj8-home-manager-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c0cdi6v2cpp0b7fxbibk353hk8nd8a4w-home-manager-generation.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c0cdi6v2cpp0b7fxbibk353hk8nd8a4w-home-manager-generation.drv' failed

There is an unread and relevant news item.
Read it by running the command 'home-manager news'.
```
