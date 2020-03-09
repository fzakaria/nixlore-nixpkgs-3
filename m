From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.09] firefox: Fix AArch64 build
Date: Mon, 09 Mar 2020 18:59:41 +0000
Message-ID: <82171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82171
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the equivalent change to d4446c563d5d7f1709cb95ce3731b56ea4578447

That particular change could not be backported as-is due to refactors in
the firefox derivation.

See #81211

*Currently waiting on builds.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82171
base-commit: 58b019cc3cda3347926cd2d36e55ed64e6e3c596
