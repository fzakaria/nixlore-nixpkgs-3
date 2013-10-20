From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] e2fsprogs: Update to 1.42.8.
Date: Sun, 20 Oct 2013 06:01:58 +0000
Message-ID: <1096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1096
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request inspired by a resize2fs near-disaster that wouldn't have happened with this version.

EDIT: ignore what's below this line; I couldn't reproduce it

I noticed that this caused many things to rebuild, including e.g. the X.Org server, which I wouldn't have expected to depend on filesystem tools.  Full list at https://gist.github.com/falsifian/7065503 .

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1096
base-commit: f6a96f71127b031590e1e50e311af7f1da6a4de5
