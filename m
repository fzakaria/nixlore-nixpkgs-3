From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding a systemd user service for Emacs in NixOS
Date: Sun, 29 May 2016 15:45:33 +0000
Message-ID: <15807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15807
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Several users are manually adding a systemd user service to their `configuration.nix`. It would be better to create a NixOS module so that people don't copy/paste half-baked definitions.

What do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15807
