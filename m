From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.4 -> 0.9.6
Date: Sat, 06 Oct 2018 17:41:07 +0000
Message-ID: <47609.c427592965@nixpkgs.nixlore.dev>
In-Reply-To: <47609@nixpkgs.nixlore.dev>
References: <47609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47609#issuecomment-427592965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47609&attempt_id=420d0df4-9e8b-4d4a-98d5-2d5d0e750175)

Attempted: heptio-ark

Partial log (click to expand)
```
t7111-reset-table.sh ............................... ok
t7112-reset-submodule.sh ........................... ok
t7201-co.sh ........................................ ok
t7300-clean.sh ..................................... ok
t7301-clean-interactive.sh ......................... ok
building of '/nix/store/bvskg1mlz6hxgp7xs8xdsxa3amvivgmk-git-2.19.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/5203jkfib3b8fbc6jqcxyls1z8smszkv-go-1.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y5nvcyy4niljgbd5w9izfxv6qxm0fznd-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i3bvvcx7czb23zds1lg645l81mbh690c-heptio-ark-0.9.6.drv': 2 dependencies couldn't be built
error: build of '/nix/store/i3bvvcx7czb23zds1lg645l81mbh690c-heptio-ark-0.9.6.drv' failed
```
