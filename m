From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: ghcjs packages: fix build of fail
Date: Mon, 23 Oct 2017 17:48:50 +0000
Message-ID: <30733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30733
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti in https://github.com/NixOS/nixpkgs/pull/30726 I discovered that `fail` fails to build with GHCJS on `release-17.09`. Apparently it also fails on `master`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30733
base-commit: 3bf2a5168a8f018a038603ecaa55b4ecbcefa633
