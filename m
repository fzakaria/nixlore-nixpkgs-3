From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Update libdrm and mesa to fix https://github.com/NixOS/nixpkgs/issues/163
Date: Wed, 24 Oct 2012 08:41:37 +0000
Message-ID: <171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This involves rebuilding xorg, but radeon doesn't work with KMS without this.  See the linked issue for more information.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171
base-commit: 1dac30b6894a123ae2e7675034c91c2d3cb1d5b6
