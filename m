From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Font settings on Plasma5 have no effect
Date: Fri, 15 Feb 2019 13:08:18 +0000
Message-ID: <55829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55829
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Changing fonts in **System Settings** in **Plasma 5** desktop seems to have no effect on my NixOS unstable system.

### Steps to reproduce

1. Open the dialog: Application Launcher -> System Settings -> Fonts
2. Adjust some fonts
3. Apply the changes

![fonts](https://user-images.githubusercontent.com/1217934/52858635-d3417c00-3111-11e9-943a-6a44c124308e.png)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.7, NixOS, 19.03pre169108.36f31600749 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre169108.36f31600749"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55829
