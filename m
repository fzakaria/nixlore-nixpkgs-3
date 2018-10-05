From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 0.11.1 -> 0.11.2
Date: Fri, 05 Oct 2018 21:55:18 +0000
Message-ID: <47933.c427509410@nixpkgs.nixlore.dev>
In-Reply-To: <47933@nixpkgs.nixlore.dev>
References: <47933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47933#issuecomment-427509410
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47933&attempt_id=ea42c434-9395-4ff4-b738-1ece6be041c3)

Attempted: vault

Partial log (click to expand)
```
t7112-reset-submodule.sh ........................... ok
t7201-co.sh ........................................ ok
t7300-clean.sh ..................................... ok
t7301-clean-interactive.sh ......................... ok
building of '/nix/store/bvskg1mlz6hxgp7xs8xdsxa3amvivgmk-git-2.19.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/5203jkfib3b8fbc6jqcxyls1z8smszkv-go-1.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y5nvcyy4niljgbd5w9izfxv6qxm0fznd-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vi8kbk0xbcgdykdnj3rdi1wl64kgjgn1-gox-0.4.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wmgdfa292kh41blr6m8qqq9hbm4g0w5d-vault-0.11.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/wmgdfa292kh41blr6m8qqq9hbm4g0w5d-vault-0.11.2.drv' failed
```
