From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] db: Reorganize Berkeley Database Packaging
Date: Fri, 31 Jan 2014 09:29:39 +0000
Message-ID: <1641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1641
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the berkeley databases resuses a lot of the same code for the
expressions of each version. This consolidates all of the build routines
similar to that of the linux kernel.

This patch also adds version 6 of BDB.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1641
base-commit: c3945b2a8c8665d98dfc9eba05903393c0677c0c
