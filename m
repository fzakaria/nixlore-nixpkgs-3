From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gthumb 3.6.0: requires shared-mime-info to display pictures
Date: Tue, 20 Feb 2018 11:20:59 +0000
Message-ID: <35216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35216
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gThumb 3.6.0 does not display any pictures in directories unless I also install shared_mime_info.
Missing dependency?

/cc maintainer: @mimadrid 

### Steps to reproduce

install gthumb  but not shared_mime_info. Browse to any directory containing pictures. No pictures shown. Works fine after installing shared_mime_info.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.81, NixOS, 18.03.git.1353ba4 (Impala)`

 - multi-user?: `yes`

 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre127921.9b25b9347d9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35216
