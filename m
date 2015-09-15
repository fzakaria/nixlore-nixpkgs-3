From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] source-han-sans: 1.001 -> 1.004
Date: Tue, 15 Sep 2015 14:52:10 +0000
Message-ID: <9875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9875
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch updates from 1.001 to 1.004. Switched from a huge monolithic archive to separated archives for each languages.
Also fixes unzipping problem, that is, the default unpack function does not handle ZIP archives. The archives contain __MACOSX directory, so that we need a explicit setSourceRoot hook.

Tested on x86_64 Linux.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9875
base-commit: 6c2993284a7bebb7e8add7c57331f4d472e9839c
