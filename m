From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Most icons missing in Digikam
Date: Wed, 24 Jul 2019 06:53:00 +0000
Message-ID: <65322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65322
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

As title.

### Steps to reproduce

1. Start Awesome WM
1. Add "digikam" to `environment.systemPackages`
1. Run Digikam

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.58, NixOS, 19.03.173085.ecc64b374b2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

![2019-07-24-184925_1105x381_scrot](https://user-images.githubusercontent.com/168301/61771508-23043c00-ae44-11e9-8a12-81242cbaa4b3.png)

I've tried installing a couple different icon packages without success. Maybe there is another step I'm missing, but I can't find any information on this. Running full KDE is not an option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65322
