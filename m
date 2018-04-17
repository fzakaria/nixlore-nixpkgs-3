From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: fix rename.nix bugs
Date: Tue, 17 Apr 2018 09:16:05 +0000
Message-ID: <39048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39048
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I think this should be a proper fix to https://github.com/NixOS/nixpkgs/issues/34253#issuecomment-367863490 of #34253. It is a bug I introduced myself.
/cc @fpletz

###### Things done

- [X] It works with SLNOS equivalent of nixops.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39048
base-commit: e0c9a255882e7a9da4604aeb561f28c72046fece
