From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon keyboard input (mostly) ignored
Date: Thu, 11 Jul 2019 18:29:10 +0000
Message-ID: <64641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64641
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After enabling pantheon and LightDM in `/etc/nixos/configuration.nix`, I can log in and see a Pantheon desktop. However, I don't seem to be able to send keyboard input to Terminal or xterm. Searching the Applications menu did work, however.

Probably unrelated, transparency seems to be broken on my machine... window shadows render as large opaque black borders on windows.

### Steps to reproduce

1. Log in to Pantheon session
2. Open Terminal by searching in Applications menu, note working input
3. Try to type in Terminal, note no change

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.58, NixOS, 19.03.173085.ecc64b374b2 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64641
