From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] qt511.qtwebengine: fix on darwin
Date: Sat, 12 Jan 2019 14:51:27 +0000
Message-ID: <53848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53848
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

QtWebEngine is broken on darwin.

Resolves: #36932

###### Things done

- It builds on macOS
- pyqt5 picks up PyQt5.QtWebEngine
- qutebrowser opens google.com (needed some hacks to fix qutebrowser itself on darwin still)

cc @matthewbauer @knedlsepp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53848
base-commit: 497e6f1705107a7d60e400e3b6dd6df5ca8bcdba
