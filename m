From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xapian_1_2_22: fix build
Date: Tue, 21 Aug 2018 09:14:05 +0000
Message-ID: <45424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45424
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 6ea7b48c2b20ab88334cea9b368fe0d0354b4926 a `notmuch`-related patch written for `xapian` 1.4.7 was applied unconditionally, breaking the build of xapian 1.2.22. Thanks @matthewbauer for pointing this out.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45424
base-commit: 6864680cbb5931b1903e39ce4fc4e07d0505c915
