From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: update 2017-10-24 -> 2018-11-30
Date: Tue, 04 Dec 2018 11:01:29 +0000
Message-ID: <51500.c444060922@nixpkgs.nixlore.dev>
In-Reply-To: <51500@nixpkgs.nixlore.dev>
References: <51500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51500#issuecomment-444060922
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
fixed-output derivation produced path '/nix/store/44l43pfm338impslqnjdbrxl9h4cfid4-noto-fonts-extra-2018-11-30' with sha256 hash '0l94aiy1b3qirg2mmbagbr0014vqk32za79pzck1acy2hgy716kq' instead of the expected hash '1lih49bqmsmblczvbl7qb1bhn
0bq8v5xkr991b3gjghpdkx584bc'
cannot build derivation '/nix/store/86vmv8dsi4vrdj6gxzcq64vlb807fgas-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/86vmv8dsi4vrdj6gxzcq64vlb807fgas-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/51500
1 package failed to build:
noto-fonts-extra

1 package were build:
noto-fonts
```
