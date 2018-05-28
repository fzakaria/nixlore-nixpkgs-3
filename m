From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: fix derivation names
Date: Mon, 28 May 2018 02:43:34 +0000
Message-ID: <41162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41162
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

all these packages were being excluded from repology because their derivation names could not be parsed.

###### Things done

- [x] built all of them on NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41162
base-commit: b6c1781e5897f07ed688dd5a36e4c99f567e7ee5
