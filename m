From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exim: parametrise package
Date: Sun, 16 Sep 2018 13:26:53 +0000
Message-ID: <46741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46741
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the definition of a custom derivation of Exim, which can be used to enable custom features such as LDAP and PAM support.

The default behaviour remains unchanged (defaulting to pkgs.exim).

---

As the default behaviour is preserved, could this be backported to `release-18.{03,09}` too?

CC: @4z3 (Exim package maintainer)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46741
base-commit: d499b7d821106964581cbb6eab5354fbdf7a6847
