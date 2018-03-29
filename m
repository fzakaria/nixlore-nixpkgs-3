From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Quodlibet does not ship translation (L10n, I18n)
Date: Thu, 29 Mar 2018 02:34:41 +0000
Message-ID: <38030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38030
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The language packs are not shipped apparently.
Application language is en_US regardless of locale.

### Steps to reproduce
start quodlibet
notice that its in en_US locale
go to "File->Plugins"
locate "Change Language" plugin
notice that its locked to System Default without ability to change

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.15.12, NixOS, 18.03pre131587.b6ddb9913f2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03, nixos-master-18.09pre133621.56fb68dcef4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38030
