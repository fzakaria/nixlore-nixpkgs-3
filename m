From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New chromium window opens in background
Date: Thu, 13 Dec 2018 13:31:55 +0000
Message-ID: <51940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51940
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

### Expected behavior

New windows should open in foreground like it does in the past.

### Steps to reproduce

1. have chromium open and the window active
2. press `Ctrl` + `n` for new window
3. window appears in background

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.87, NixOS, 18.09.1651.4f3446f2991 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1651.4f3446f2991, nixos-hardware, nixos-unstable-19.03pre162468.ad3e9191d16"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
- Chromium 71.0.3578.80
- DE: GNOME 3

Also reproducible in 18.09.1636.b144dfa3b27.

Last known good state: 18.09.1446.db561c90ef3 with Chromium 70.0.3538.110.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51940
