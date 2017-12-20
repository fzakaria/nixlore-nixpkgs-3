From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xfce: Unable to start notification daemon: Another notification xndaemon is already running
Date: Wed, 20 Dec 2017 21:39:50 +0000
Message-ID: <32911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32911
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![screenshot_2017-12-20_21-36-01](https://user-images.githubusercontent.com/1643293/34229918-f0ea42b8-e5cd-11e7-8e00-3c2e8d87d9b7.png)

This doesn't seem to be related to any of Xfce pull requests that I've recently merged, and it certainly was present before I merged in #23382.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.7, NixOS, 18.03.git.40702af (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"overlay, nixos-18.03pre122666.afe9649210c"`
 - channels(chronos): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32911
