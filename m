From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME: no suspend or hibernate from menu
Date: Wed, 09 May 2018 21:11:14 +0000
Message-ID: <40251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40251
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

there is **only restart** and **power off**.

the search show a related gnome shell extension. we might need that.

![suspend](https://user-images.githubusercontent.com/91113/39839982-37be47a6-53de-11e8-9799-264684236a03.png)

similar to https://github.com/NixOS/nixpkgs/issues/40249

### Steps to reproduce

1. use gnome desktop
2. try to **suspend** or **hibernate** from menu

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.03.132275.2352d46904d (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132275.2352d46904d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40251
