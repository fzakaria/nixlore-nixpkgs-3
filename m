From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux cross stdenv: Fix eval errors
Date: Wed, 17 May 2017 17:48:14 +0000
Message-ID: <25862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25862
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`pkgsNoParams` was removed by me, but then #25035 was merged using it, leading to an unbound identifier.

It would be nice to get travis to do build release-cross.nix or something to catch these things.

###### Things done

Evaluated tests locally

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25862
base-commit: 6d599b791ec5d04504b90743447c23d3d23e10fc
