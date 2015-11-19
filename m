From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zsh: reenable tests, allow override of configureFlags
Date: Thu, 19 Nov 2015 16:24:29 +0000
Message-ID: <11155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11155
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this allows configureFlags to be overriden, and reenables all tests beside those breaking because of no tty beeing available in hydra build environment

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11155
base-commit: 70d7cfdb8c4bb970daff73418389d7dbadf69005
