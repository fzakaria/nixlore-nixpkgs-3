From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: 239.20190110 -> 239.20190219
Date: Tue, 19 Feb 2019 22:09:20 +0000
Message-ID: <56071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56071
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix CVE-2019-6454. See https://www.openwall.com/lists/oss-security/2019/02/18/3.

Changes from https://github.com/NixOS/systemd/pull/26.

Checked that these patches fix the issue and ran a few NixOS tests.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56071
base-commit: e20188f181ca51882984daaee237a95f2fc5e7c9
