From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/services/samba: install samba when nixos module is enabled
Date: Fri, 17 Apr 2020 21:41:52 +0000
Message-ID: <85464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85464
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It’s confusing that when I set `services.samba.enabled = true;` in `configuration.nix` I can’t use samba because `smbpasswd` is not (straightforwardly) accessible.

This fix was suggested in https://github.com/NixOS/nixpkgs/issues/22435.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85464
base-commit: 2dfcbdb54865a5d58170f3bfe6df23a160247d97
