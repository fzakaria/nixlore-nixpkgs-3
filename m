From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "dropbox: add mesa, libxshmfence and libpthreadstubs"
Date: Tue, 11 Dec 2018 21:32:19 +0000
Message-ID: <51883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51883
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks eval

This reverts commit 1d83bd047bb68edec27b8dccb254c97c3ff2f9db.

###### Motivation for this change

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51883
base-commit: 13938acd034c645e2012f85925e9cdbf34dcb70a
