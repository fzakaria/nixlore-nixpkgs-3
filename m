From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Ocaml/upgrade and new
Date: Sat, 08 Jun 2013 07:38:08 +0000
Message-ID: <601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work on ocaml packages:
  new: dypgen, lablgl, patoline, ocaml-cairo, camlimages
  updated: ocamlnet, lablgtk, sqlite3, camlzip, omake

Notes:
  most of the updated packages did not compile with ocaml-4.00.1
  omake needs an rc1 version to compile camlimages with 4.00.1
  since this is rc, I kept the current version as default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601
base-commit: c9208b9a23531d9c5d0ab796c7c1d2de2f4e6ab2
