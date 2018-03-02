From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clean language-specific package-maintainer-oriented interfaces on top of cross-compilation-aware core build infrastructure
Date: Fri, 02 Mar 2018 14:48:37 +0000
Message-ID: <36218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36218
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#36217 will bring us new core infrastructure designed to cover the full general complexity of cross-compilation. On top of it, we need language specific facilities (e.g `buildCPackage`) that make the common cases for normal packages straightforward.

Action item from #35543

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36218
