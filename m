From: "evelant" <evelant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update mysql-workbench version
Date: Wed, 06 Mar 2013 19:13:22 +0000
Message-ID: <356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356
X-GitHub-Login: evelant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 5.2.39 did not build anymore. Updated version to 5.2.47 and added a few dependencies it needed. The wrapProgram to start gnome-keyring-daemon automatically does not appear to work. I have to manually start gnome-keyring-daemon to connect to databases. Not sure how to fix that since I don't really understand what it is doing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/356
base-commit: 85d464a031c6ac79eb565bdfb49a496dbda9c0c8
