From: "baccenfutter" <baccenfutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hardcoded user and group in openldap.nix
Date: Sun, 25 Jan 2015 15:55:28 +0000
Message-ID: <5955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5955
X-GitHub-Login: baccenfutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While studying openldap.nix I stumbled across what appears to be a bug:

https://github.com/NixOS/nixpkgs/blob/release-14.12/nixos/modules/services/databases/openldap.nix#L66

Same goes for lines 70 and 76.

If it is a bug, it was introduced by: https://github.com/NixOS/nixpkgs/commit/cb691265b65bd207741dc2798ff3cc911ff01437

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5955
