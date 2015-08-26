From: "bosu" <bosu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] containers: fix interfaces option bugs
Date: Wed, 26 Aug 2015 19:15:02 +0000
Message-ID: <9461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9461
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default should be [], no need to check it for INTERFACES
variable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9461
base-commit: 8c2f7fcfeda241e891b6913166ab0c7f2caab5fa
