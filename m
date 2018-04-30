From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vit package is marked as linux-only
Date: Mon, 30 Apr 2018 22:00:32 +0000
Message-ID: <39762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39762
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For some reason the [`nixpkgs.vit`][vit] package is marked as `platforms = pkgs.lib.platforms.linux` even though it should run just fine on other platforms.

[vit]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/vit/default.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39762
