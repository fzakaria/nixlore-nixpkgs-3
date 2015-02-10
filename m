From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Add cdemu packages and module
Date: Tue, 10 Feb 2015 05:56:10 +0000
Message-ID: <6278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6278
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds cdemu to nixos. Everything works for me, but it is my first contribution, so there might be some stylistic issues. Especially the desktop integration is a bit fishy. Maybe somebody with experience in packaging gnome apps will know a better way to set up the gtk3 gsettings schemas for the image analyzer.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6278
base-commit: eeb5319a43b9a1757b2ae33a71b142ab4b45fceb
