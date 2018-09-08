From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nant, boo, banshee: remove
Date: Sat, 08 Sep 2018 08:36:26 +0000
Message-ID: <46355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46355
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Going through failures for ZHF #45960. Remove 3 dead packages:

- `nant`:  our version is from 2015, doesn't build, upstream project is dead, only used by `boo`.
- `boo`:  marked broken since June 2016, no attempts to fix.
- `banshee`: the only package depending on `boo`, hence broken since June 2016, last upstream release 2014.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46355
base-commit: 2031c0ebfeba4cd2bf24058030da95a56c9b6e91
