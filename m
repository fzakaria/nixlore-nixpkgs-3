From: "mpcsh" <mpcsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/caddy: improve documentation
Date: Tue, 22 Aug 2017 21:24:10 +0000
Message-ID: <28481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28481
X-GitHub-Login: mpcsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
There was no documentation for the "config" option, and it wasn't quite clear whether it was supposed to be a file, a string, or what. This commit removes that ambiguity.

###### Things done
(I haven't done any testing because I've only changed documentation)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Also, the diff is a bit messy because the indentation was off, and my editor fixed it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28481
base-commit: 1f4fdbcb7ff0604c3eb1d027c93c7ec80d57a107
