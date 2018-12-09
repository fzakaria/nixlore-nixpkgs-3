From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [18.09] rust-cbindgen: 0.6.2 -> 0.6.7
Date: Sun, 09 Dec 2018 23:51:21 +0000
Message-ID: <51805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51805
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update is required for the upcoming firefox release. We can defer merging until the firefox bump has arrived since it provides little value and causes useless rebuilds.

I did successfully rebuild the stable firefox and the latest ffx beta release with this bump.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51805
base-commit: 13938acd034c645e2012f85925e9cdbf34dcb70a
