From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] canto-{curses,daemon}: Add packages
Date: Sun, 08 Feb 2015 14:01:45 +0000
Message-ID: <6229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6229
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the RSS/Atom feedparser `canto-curses` and its daemon `canto-daemon`.

The daemon is realized with a systemd user service and can be activated via `services.canto-daemon.enable = true`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6229
base-commit: b84104a381de29691d1809b6aa4ea6fbb1dd51c3
