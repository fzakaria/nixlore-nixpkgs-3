From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Fixes and updates on qt-4.8, qtcreator, opera, dia and geany
Date: Tue, 27 Nov 2012 23:37:47 +0000
Message-ID: <199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request contains some fixes for the following packages:
- qt-4.8: I simply added an option allowing to build qt with the -developer-build configure argument.
- qtcreator: I updated it to 2.6.0 and fixed the QmlDesigner plugin build.
- opera, dia and geany: Removed the obsolete $out/share/icons/hicolor/icon-theme.cache file. This file creates collisions between multiple packages when used together.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199
base-commit: d00afb644fc5bf3e8038fe817e181b85e53a285a
