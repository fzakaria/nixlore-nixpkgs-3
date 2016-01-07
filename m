From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacsPackagesNg.evil-mc: Fix license typo
Date: Thu, 07 Jan 2016 15:35:33 +0000
Message-ID: <12212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12212
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license attribute `gpl3plus` is wrong and should be `gpl3Plus` instead. This fixes all recent travis errors.

The typo was introduced in d3de3db07769c5a6c6d57db7e86b128a494e645e.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12212
base-commit: 094723f0bc5046b396630619815bb1d839622d5d
