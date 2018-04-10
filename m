From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "zfs, spl: 0.7.6 -> 0.7.7"
Date: Tue, 10 Apr 2018 03:48:10 +0000
Message-ID: <38668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38668
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8c3cb029e0f4b771676d1e291f1316353ec9a0eb.

See issues #38666 and zfsonlinux/zfs#7401. Untested - but hopefully okay to go in 18.03.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38668
base-commit: 62658a37e37f5a2f735a3f0e32c20e5c900ded55
