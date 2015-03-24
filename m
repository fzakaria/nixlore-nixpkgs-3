From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Delete redundant clppcre expression
Date: Tue, 24 Mar 2015 23:14:22 +0000
Message-ID: <6971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6971
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The top-level name clppcre has no reverse dependencies, is out-of-date, and appears to have been superceded by lispPackages.cl-ppcre.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6971
base-commit: 9a75c1d7c8ee19046ce67f2dc725821d2d5452fa
