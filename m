From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/61] rust: preliminary cross compilation support
Date: Wed, 26 Sep 2018 07:18:35 +0000
Message-ID: <47386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47386
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moves some things to native build inputs in rust infrastructure to get
things working. rustPlatform has to get rust from buildPackages in
order to get the proper version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47386
base-commit: ab925bf66284c9b81499b75c451592ef66452a76
