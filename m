From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.aiorpcx: 0.17.0 -> 0.18.3
Date: Wed, 03 Jul 2019 00:04:43 +0000
Message-ID: <64118.r257205902@nixpkgs.nixlore.dev>
In-Reply-To: <64118@nixpkgs.nixlore.dev>
References: <64118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64118#pullrequestreview-257205902
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-review pr 64118` fails, break electrum due to version bounds
```
 ERROR: No matching distribution found for aiorpcx<0.18,>=0.17 (from Electrum==3.3.6)
cannot build derivation '/nix/store/2wdgiv8y1qspvcamp02z0rj5bl9pgqk5-env.drv': 1 dependencies couldn't be built
[0 built (1 failed), 43 copied (73.5 MiB), 24.5 MiB DL]
error: build of '/nix/store/2wdgiv8y1qspvcamp02z0rj5bl9pgqk5-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64118
1 package failed to build:
electrum
```
