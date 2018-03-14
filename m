From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: never assert stdenv.isLinux or stdenv.isDarwin
Date: Wed, 14 Mar 2018 21:16:10 +0000
Message-ID: <37029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37029
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assertions shouldn't be used in Nixpkgs for checking the platform. "meta.platforms" provides a much more robust way of handling this.

This treewide commit removes all references to 'assert stdenv.isLinux' and 'assert stdenv.isDarwin'.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37029
base-commit: 1af9958f0941a98ee69f7294b4ab6af677770f2f
