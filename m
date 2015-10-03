From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mozart: fix tcl/tk issues and clean up
Date: Sat, 03 Oct 2015 21:34:11 +0000
Message-ID: <10214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10214
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binaries installed by the Mozart expression need Tcl/Tk version 8.5 and the `ozwish` binary also needs `TK_LIBRARY` set to the correct path in order to work properly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10214
base-commit: 85eb69ec5c4e815352d79e7d1fea82802b384912
