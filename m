From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update elm to 0.14.
Date: Sun, 28 Dec 2014 13:40:09 +0000
Message-ID: <5488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5488
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that elm now has a different package split: The existing hackage
Elm 0.13 package was split into elm-compiler, elm-make and
elm-package.

I kept the 0.13 version of elm around in case someone depends
on it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5488
base-commit: 0dcdb3c76aee0be90b1be739ad160b010706fc00
