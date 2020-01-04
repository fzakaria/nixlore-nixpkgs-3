From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docbook-xsl: Fix reproducibility when building docs
Date: Sat, 04 Jan 2020 22:25:32 +0000
Message-ID: <76955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76955
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building docs generate.consistent.ids was not respected for indexes.

https://github.com/docbook/xslt10-stylesheets/pull/88
https://sourceforge.net/p/docbook/bugs/1385/

This lead to r13y failures in `udisks2.devdoc`.

- [x] Verified that `docbook-xsl` and `docbook-xsl-nons` build with the patch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76955
base-commit: 2dc4ab36772dfaf124af4d90e99c68038f46baa0
