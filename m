From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv.mkDerivation: rename `meta.evaluates` -> `meta.available`
Date: Sun, 18 Feb 2018 13:39:14 +0000
Message-ID: <35111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35111
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A much better name for this thing.

I just introduced it in #33057, so

- I don't think anyone outside nixpkgs uses it yet.
- There were no stable releases with this feature so I feel like its fine to change it without any grace period. Its master, after all.

###### Things done

- [X] No derivations change.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35111
base-commit: 1098c071e59c2e33688746d52900b71d2ccab74a
