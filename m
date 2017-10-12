From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin: fix assorted xcbuild builds
Date: Thu, 12 Oct 2017 01:33:46 +0000
Message-ID: <30338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30338
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes adding a new xcbuild-based libutil build to test the waters a bit there. We'll need to get xcbuild into the stdenv bootstrap before we can make the main build, but it's nice to see that it can work.

cc @matthewbauer @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30338
base-commit: 1c9863aafebb67b47c48b453973c75bc38798a98
