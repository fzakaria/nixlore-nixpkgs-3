From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix: use boehmgc with enableLargeConfig = true
Date: Wed, 04 Jul 2018 14:26:40 +0000
Message-ID: <43021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43021
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From source-code comment I expect we should be fine with that setting:
/* overflows at roughly 128 GB  */
Fixes #43015 and also similar issues, hopefully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43021
base-commit: 77153c4cdb6e00f7094ea62ca29effff0bd225d4
