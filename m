From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] make-tarball: also check for licenses & versions
Date: Wed, 18 Jul 2018 03:25:40 +0000
Message-ID: <43718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43718
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will block releases on missing licenses & version numbers.

Closes #43231

Note that this is still broken! This should not be merged until #43716 & #43717 are closed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43718
base-commit: eba8679bc50e6f1ca6175b1a92eef2b104317605
