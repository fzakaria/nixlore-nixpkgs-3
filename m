From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stdenv: better names for cc and bintools
Date: Wed, 25 Apr 2018 00:52:23 +0000
Message-ID: <39458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39458
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Mostly beautification, but with a long `crossSystem.config` I managed to break `nix-build` on XFS without this. See commit messages.

###### Things done

- [X] Writing this from a system with these patches applied.
- [X] Fits CONTRIBUTING.md.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39458
base-commit: 5e1603f1fde4c2b77ec3f1c560fde30c735efb81
