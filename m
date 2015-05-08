From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Haskell: explicit reflex-dom dependencies for GHCJS
Date: Fri, 08 May 2015 20:02:26 +0000
Message-ID: <7767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7767
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building `reflex-dom` for GHCJS, the following dependencies are notneeded and will fail to build: glib, gtk3, webkitgtk3, webkitgtk3-javascriptcore. Now we explicitely need the dependencies needed for building for GHCJS.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7767
base-commit: 1da4d8b5c927413238531c166c64a966997873d5
