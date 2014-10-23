From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: adding test/test_support.py module in all python versions
Date: Thu, 23 Oct 2014 15:20:24 +0000
Message-ID: <4637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4637
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- test/test_support.py module is used by many libraries which backport python
  3.0 functionality to 2.6/2.7
- enable subprocess32 tests (now passing for python 2.6/2.7)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4637
base-commit: 2c0cc6cedc2bbcaa273facc2251f147050ab4d9c
