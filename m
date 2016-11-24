From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql: fix build on darwin
Date: Thu, 24 Nov 2016 09:11:12 +0000
Message-ID: <20684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20684
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build of postgresql on OS X as [reported](https://github.com/NixOS/nixpkgs/commit/589cc65306229223176010d0b512fd676c491df6#commitcomment-19941795) by @jwiegley.

Tested on both NixOS en OS X.

@edolstra this also needs to be cherry picked on `release-16.09`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20684
base-commit: b59167ce0e9b643a7d05739f5fd35cef36447d03
