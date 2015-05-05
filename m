From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] newsbeuter: 2.8 -> 2.9
Date: Tue, 05 May 2015 21:59:53 +0000
Message-ID: <7716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7716
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This release has a logic error which causes the newsbeuter cache to be
deleted on exit iff urls contains a single URL [1](no problem for n > 1).

As a user I consider this an insignificant nuisance compared to the number
of bugfixes also in this release.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7716
base-commit: d13385caf3d7c1d9d346206037cb8d8e8bfb777c
