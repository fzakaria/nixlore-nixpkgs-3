From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] qt5.qtwebengine: fix on darwin (again)
Date: Tue, 26 Feb 2019 22:53:59 +0000
Message-ID: <56440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56440
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a continuation of #53848 that fixes some of the breakage coming after #54986 and also fixes qt59.qtwebengine.

I'm trying to switch away from `substituteInPlace` to using patches to improve maintainability.

#### Things done

* [x] qt59.qtwebengine builds
* [x] qt511.qtwebengine builds
* [x] Test with qutebrowser

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56440
base-commit: 0a88820fc950a1415ae8b3afbf9d30c05d1160e0
