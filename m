From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] krb5: add linux keyring support
Date: Mon, 20 Aug 2018 03:39:53 +0000
Message-ID: <45363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45363
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires some minor hoop-hopping because it's involved in the
Linux bootstrap, but it's nothing too complicated.

Fixes #43289

Backport of #45360

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45363
base-commit: f45cefe91a87e0c407754e10ece27b61dc43a400
