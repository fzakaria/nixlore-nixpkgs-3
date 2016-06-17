From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Fri, 17 Jun 2016 09:57:31 +0000
Message-ID: <16286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This set of changes, basically, has one goal: make gnupg work out of the box on OS X.
1. `pinentry_mac` is now used instead of `pinentry` by default on Darwin.
2. `gnupg` is built with the correct path to the `pinentry` binary.

I should point out that I did not test this changes on Linux but I expect them not to affect anything.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16286
base-commit: 236a32069a50537620fc41e8867f106f21ca6239
