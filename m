From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Create wrapper package for fcitx with plugins.
Date: Wed, 05 Nov 2014 01:41:57 +0000
Message-ID: <4839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4839
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This creates a wrapper package for fcitx so that plugins can be enabled by the user.  This is based on the wrapper package for pidgin-with-plugins.

By using this wrapper instead of the fcitx package itself, it will be possible for the user to enable/disable plugins.

This is an improvement over #4713 that just makes a wrapper package with the plugins instead of creating an entire new package that must be compiled.  This also closes the issue #4550.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4839
base-commit: cf665e9fefe136f00ce57127b0db1927e935c45c
