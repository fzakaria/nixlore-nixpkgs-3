From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Ocaml oasis
Date: Fri, 31 Jan 2014 11:06:42 +0000
Message-ID: <1643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1643
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add OCaml Oasis

OCaml Oasis is a configure/build/install system for OCaml proget (like Cabal for Haskell).

Also add and upgrades other related packages:
- Upgrade Type_conv (needed for oasis)
- Add ocamlmod, ocamlify, odn (needed for oasis)
- Upgrade OCaml react (oasis facilitates its build)
- Upgrade OCaml Batteries (actually unrelated to oasis but a good thing anyway, I suppose)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1643
base-commit: 5729457d50350fae4c2a0426e7e7574cc6a2b5d4
