From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perl-BoostGeometryUtils: fix OOM in tests
Date: Tue, 07 Jul 2015 20:35:14 +0000
Message-ID: <8691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8691
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The included patch from Debian resolves an out-of-memory error occurring when running the test suite with Perl version 5.19.4 or later.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8691
base-commit: 08ff83eab3ade9c923e36f03bc09d297bbe5e9f3
