From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Upgrade plex to 0.9.12.11.1406
Date: Fri, 25 Sep 2015 02:58:44 +0000
Message-ID: <10049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10049
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgraded version. New binaries need libstdc++.so.6 so I made a symlink to that one. Not sure if that is the proper way to do it.

Fixes #9996

Thanks @joshuafcole for help.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10049
base-commit: 83ac62eb5d19625338dea35dd63e4f684e0dca38
