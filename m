From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "gcc-arm-embedded: remove"
Date: Sat, 15 Dec 2018 01:52:06 +0000
Message-ID: <52146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52146
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This (fully) reverts commit c327df544ae0875ce71b0a82ae7a650a8e34a268.

Fixes #51907.

some people still need gcc-arm-embedded to be available.

/cc @ejpcmac

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52146
base-commit: 562c62039821a276dc342258ec5efef73022fdcf
