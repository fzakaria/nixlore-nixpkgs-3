From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fixes for NixOps issue #350
Date: Thu, 22 Oct 2015 18:00:31 +0000
Message-ID: <10546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10546
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These fixes are not only related to NixOS/nixops#350 of course but also fix two other things:
- Correct system activation for dashes in pathnames for `fileSystems`.
- Nix Daemon being dependant on whether /nix/store is/was mounted.

Cc: @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10546
base-commit: 657b1ccc479ff2fb98aa1b9182d50e4eb3f49b2e
