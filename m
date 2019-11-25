From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests: fail on failing subtests
Date: Mon, 25 Nov 2019 00:11:27 +0000
Message-ID: <74089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74089
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This was the behaviour in the perl test driver too and a regression.

Also cleaned up unused imports

cc @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74089
base-commit: 9a2c7caa43f1cb83b3efd156de35aea85196f32f
