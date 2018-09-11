From: "The-Compiler" <The-Compiler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qutebrowser: Fix patching of standarddir.py
Date: Tue, 11 Sep 2018 18:34:48 +0000
Message-ID: <46535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46535
X-GitHub-Login: The-Compiler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original patch was broken since https://github.com/qutebrowser/qutebrowser/commit/a85e19a5e1ae6792159fe0922ee5ba57815df132 because an `APPNAME` variable was introduced there.

I haven't done any testing at all, as I'm not a NixOS user (I'm the upstream maintainer).

cc @abbradar who introduced the patching in 9b4a7984a4803ed5ab9c9515682778444370eb01

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46535
base-commit: 7df273e71dcb8e7599ed63be4913be1357940fcf
