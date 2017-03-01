From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_Revert_"buildRustPackage:_fix_deprecated_use_of_reg?= =?utf-8?q?istry.index_config=E2=80=A6?=
Date: Wed, 01 Mar 2017 19:13:24 +0000
Message-ID: <23342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23342
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e8aa8cc94be45103fcd32b5f0bfee4a55eae4080.

It's broken (https://github.com/NixOS/nixpkgs/issues/23282), and it's safe to revert while I figure out why it broke/how to do this correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23342
base-commit: 337356448a9ce7f6ca4ba345af76b8625e4eb2c7
