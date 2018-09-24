From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ISO/OVA closure size reductions
Date: Mon, 24 Sep 2018 19:57:17 +0000
Message-ID: <47296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47296
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A few things to partially address #47292. Gets rid of GCC and Qt4 from the .ova build products (and GCC from the .iso)

- Properly strips nfs-utils binaries
- Disables Qt4 in the graphical profile (pretty soon we should make this the default everywhere)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47296
base-commit: 0a8bbcbac595ee31e2f60ff32d279889025549a3
