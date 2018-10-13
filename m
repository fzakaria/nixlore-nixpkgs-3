From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: fix evaluation with `allowAliases = false`
Date: Sat, 13 Oct 2018 22:33:04 +0000
Message-ID: <48339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48339
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

fix evaluation when using the configuration option `allowAliases = false`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48339
base-commit: a80026ec0b78c656cc18d4121440e60274125552
