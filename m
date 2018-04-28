From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XFCE: main screen stays dark after hibernate
Date: Sat, 28 Apr 2018 10:52:47 +0000
Message-ID: <39648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39648
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After i resume from hibernate, the screen of the notebook stays dark, only an attached display shows the picture. I can still move the mouse to the dark screen...

![screenshot_2018-04-19_17-08-16](https://user-images.githubusercontent.com/91113/39395747-baa52d60-4ae2-11e8-948b-a11005121a05.png)

### Steps to reproduce

1. hibernate
2. resume
3. ???

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.36, NixOS, 18.03.132155.b50443b5c4a (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.03, nixos-hardware, unstable-18.09pre133640.ea145b68a01"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39648
