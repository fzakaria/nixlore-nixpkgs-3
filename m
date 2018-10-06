From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webhook: init at 2.6.8
Date: Sat, 06 Oct 2018 04:00:18 +0000
Message-ID: <47911.c427543759@nixpkgs.nixlore.dev>
In-Reply-To: <47911@nixpkgs.nixlore.dev>
References: <47911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47911#issuecomment-427543759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47911&attempt_id=efdedf98-609f-4af5-89ef-9d053879a662)

Attempted: webhook

Partial log (click to expand)
```
t7106-reset-unborn-branch.sh ....................... ok
t7110-reset-merge.sh ............................... ok
t7111-reset-table.sh ............................... ok
t7112-reset-submodule.sh ........................... ok
t7201-co.sh ........................................ ok
building of '/nix/store/bvskg1mlz6hxgp7xs8xdsxa3amvivgmk-git-2.19.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/5203jkfib3b8fbc6jqcxyls1z8smszkv-go-1.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y5nvcyy4niljgbd5w9izfxv6qxm0fznd-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ykdf3442n0h8aszyi74z2x56jp0xwdhy-webhook-2.6.8.drv': 2 dependencies couldn't be built
error: build of '/nix/store/ykdf3442n0h8aszyi74z2x56jp0xwdhy-webhook-2.6.8.drv' failed
```
