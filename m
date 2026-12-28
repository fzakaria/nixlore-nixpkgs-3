From: "4jamesccraven" <4jamesccraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixd
Date: Mon, 28 Dec 2026 05:31:30 +0000
Message-ID: <607435.c8140341433@nixpkgs.nixlore.dev>
In-Reply-To: <607435@nixpkgs.nixlore.dev>
References: <607435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607435#issuecomment-8140341433
X-GitHub-Login: 4jamesccraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not the person you replied to, but I'm subbed to the issue, lol. Here's mine:
```
$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0, NixOS, 27.05 (Axolotl), 27.05.20261224.c6886d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ag0zj82rk55l3r28zvx98dyx9lnzrza2-source`
```
If it helps any [here](https://github.com/4jamesccraven/dotfiles/blob/1deaa011192c9bf82ecc34cd0a72a80d619b2855/flake.lock) is my lockfile as well. I'm sure this commit is the broken one for me; I just commented out nixd until a fix is merged.

Sorry if I'm speaking out of turn 😅
