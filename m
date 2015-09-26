From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] guile: use GNU libtool even on darwin
Date: Sat, 26 Sep 2015 03:18:30 +0000
Message-ID: <10068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10068
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guile needs GNU libtool for `libltdl`. I'm not sure if this counts as a mass-rebuild, as I don't know how many reverse dependencies guile has.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10068
base-commit: ef472a60d8aa171f6d65dffde38504b2ca27cd18
