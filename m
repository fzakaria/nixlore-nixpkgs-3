From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE wallet crashes on start (plasma5)
Date: Fri, 03 Apr 2020 21:10:41 +0000
Message-ID: <77290.c608667922@nixpkgs.nixlore.dev>
In-Reply-To: <77290@nixpkgs.nixlore.dev>
References: <77290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77290#issuecomment-608667922
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure, but I'm running unstable and it's not fixed there.

```
rick@nixos-asus:~$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.13-hardened, NixOS, 20.09pre218613.ae6bdcc5358 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(rick): `""`
 - channels(root): `"nixos-20.09pre218613.ae6bdcc5358, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
