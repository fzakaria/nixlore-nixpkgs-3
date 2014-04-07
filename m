From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: implement `systemd.services.dataPrefix`, add a few example modules using this
Date: Mon, 07 Apr 2014 21:11:05 +0000
Message-ID: <2165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2165
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have a single one location to change dataPrefix(default /var) of modules. I need this to implement systemd user services.

This commit does not try to fix everything, it's just here to start somewhere and later i will fix other modules as needed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2165
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
