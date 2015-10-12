From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bump nix version requirement to 1.10, fixes #10337
Date: Mon, 12 Oct 2015 06:32:31 +0000
Message-ID: <10340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10340
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 2d9885d we encourage to use 1.10 features (and we do use them),
but we only check for 1.8. This goes for both master and 15.09 nixpkgs versions.

@edolstra: I assume it was meant that 15.09 requires nix-1.10.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10340
base-commit: 3d0c064d1b047975464272921561d41d28b4a2e2
