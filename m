From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] top-level/release.nix: add patchShebangs test
Date: Sun, 16 Sep 2018 17:54:49 +0000
Message-ID: <46756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46756
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently failing but nobody noticed!

###### Motivation for this change

The failure causes all sorts of subtle issues so best to catch it early and loudly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46756
base-commit: 06c63123ccfbe3fa21b74819050281c6394ae6eb
