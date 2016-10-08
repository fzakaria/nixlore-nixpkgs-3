From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_jre8=5Fheadless:_'minimal'_attribute_is_added_to_'o?= =?utf-8?q?penjdk-darwin/8.nix'=E2=80=A6?=
Date: Sat, 08 Oct 2016 04:10:14 +0000
Message-ID: <19348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19348
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

jre8_headless introduced in #19167 overrides 'minimal' attribute in openjdk8 to true, but such attribute has never been set in darwin ('openjdk-darwin/8.nix'). Despite of being very minor issue, it seems to result in many travis-ci build failure right now.

---

… so that jre8_headless can be evaluated without an error

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19348
base-commit: 02d7fbb678b7ee1749466143202c9651b428cd0f
