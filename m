From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.11] phpunit: 13.4.6 -> 13.5.4
Date: Sat, 26 Dec 2026 14:26:19 +0000
Message-ID: <607654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607654
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #605484 to `release-26.11`.

The automatic backport failed because `release-26.11` is still on phpunit 13.4.6, so the update was applied directly from 13.4.6 to 13.5.4.

- [x] Built `phpunit` on x86_64-linux (including `versionCheckHook`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607654
base-commit: de77d7f9eb242c247a053146f8dfba42a43b0086
