From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] setup.sh: put SHELL in flagsArray
Date: Sun, 27 Jan 2019 02:15:29 +0000
Message-ID: <54652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54652
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don’t want to modify makeFlags, that is given to us by our
environment. Adding to it could lead to duplicates after repeated use.

Fixes #27533

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54652
base-commit: 92f0f8dd68e9456c1dff0f6ffa864ebd0ca87293
