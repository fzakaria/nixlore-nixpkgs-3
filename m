From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system regularly freezing
Date: Wed, 22 May 2019 02:48:08 +0000
Message-ID: <61851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61851
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As far as I can tell, this is reproducible with my [dotfiles](https://github.com/aaronjanse/dotfiles) on a MacbookPro 12,1.

I reinstalled a few days ago (with the same dotfiles) and still have the same issue.

Anywhere between 30 minutes and 12+ hours of booting my computer, my system suddenly freezes. My mouse won't move and the shortcuts to switch out of x11 don't work.

### Steps to reproduce

1. Install my [dotfiles](https://github.com/aaronjanse/dotfiles) on a Macbook Pro 12,1.
2. Use computer for 30 min to 12+ hours
3. Computer freezes

## Technical details

journalctl:
https://gist.github.com/aaronjanse/255b76ffac65f7e943a33ad89a59804f

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.44, NixOS, 19.09pre180136.f9f3d6b210f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(ajanse): `"nixos-19.09pre180136.f9f3d6b210f"`
 - channels(root): `"nixos-19.09pre180136.f9f3d6b210f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61851
