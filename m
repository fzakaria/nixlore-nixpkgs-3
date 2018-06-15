From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Remove legacy cross, add aliases
Date: Fri, 15 Jun 2018 02:52:42 +0000
Message-ID: <42060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This removes the legacy cross stuff & replace with equivalent aliases.

In addition, ```pkgsCross``` attribute is introduced which maps each of the example platforms to a cross compilation package set.

We also need to add eglibc attribute (which has apparently never been packaged!) The AVR alias is also apparently broken.

Related: https://github.com/NixOS/nixpkgs/issues/39087

/cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42060
base-commit: 46b03cd5b2ed13cd9534192cefa1396ca861a835
