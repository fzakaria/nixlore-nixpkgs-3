From: "sjourdois" <sjourdois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] byobu: 5.87 -> 5.98
Date: Wed, 11 Nov 2015 10:26:44 +0000
Message-ID: <10962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10962
X-GitHub-Login: sjourdois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make byobu depend on either tmux or screen. tmux is default, you can
use screen by changing textual-window-manager to screen.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10962
base-commit: 39a996731e5b7268937a30a15606e8dedda8263a
