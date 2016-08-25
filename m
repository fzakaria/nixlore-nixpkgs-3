From: "aspiwack" <aspiwack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difference between `nix-shell -A sthg` and `nix-shell shell.nix`
Date: Thu, 25 Aug 2016 09:35:36 +0000
Message-ID: <17984.c242330959@nixpkgs.nixlore.dev>
In-Reply-To: <17984@nixpkgs.nixlore.dev>
References: <17984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17984#issuecomment-242330959
X-GitHub-Login: aspiwack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce with an older nixpkgs version:
```
$ ﻿⁠⁠⁠⁠nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09pre83147.df89584
```
