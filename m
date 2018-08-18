From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode crash on 'open folder'
Date: Sat, 18 Aug 2018 00:13:19 +0000
Message-ID: <45286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45286
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`GLib-GIO-ERROR **: 19:10:11.204: No GSettings schemas are installed on the system`
Seems to be related to #26560 and #38919

### Steps to reproduce
Try to open a folder with vscode.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.1, NixOS, 18.09pre149415.8395f9aa85e (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos, nixpkgs"`
 - channels(okina): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45286
