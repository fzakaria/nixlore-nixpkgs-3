From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 11.3.4 -> 11.4.0 (plus related)
Date: Tue, 23 Oct 2018 11:44:42 +0000
Message-ID: <48870.c432213150@nixpkgs.nixlore.dev>
In-Reply-To: <48870@nixpkgs.nixlore.dev>
References: <48870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48870#issuecomment-432213150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48870&attempt_id=dda35f10-a1c2-4515-936a-638e08c194a3)

Attempted: gitaly, gitlab-workhorse

The following builds were skipped because they don't evaluate on x86_64-darwin: gitlab

Partial log (click to expand)
```
t7111-reset-table.sh ............................... ok
t7063-status-untracked-cache.sh .................... ok
t7201-co.sh ........................................ ok
t7300-clean.sh ..................................... ok
t7301-clean-interactive.sh ......................... ok
t7112-reset-submodule.sh ........................... ok
t7401-submodule-summary.sh ......................... ok
building of '/nix/store/6kl1pd2wyngah7s4kvc9kf08pm4vyj6b-git-2.19.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/iafy37m3l5377l0rymgy7yd795qaqggd-gitlab-workhorse-7.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g2y32nay3ljb1sx79q7dn1d3h912k0yl-gitaly-0.125.1.drv', '/nix/store/iafy37m3l5377l0rymgy7yd795qaqggd-gitlab-workhorse-7.0.0.drv' failed
```
