From: "waaaaargh" <waaaaargh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: Add vmtest for sudo.
Date: Sun, 08 Mar 2015 21:25:43 +0000
Message-ID: <6721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6721
X-GitHub-Login: waaaaargh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sudo is broken at the moment, complaining about the file
'/libexec/sudo/sudoers.so' not being owned by root (uid=0).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6721
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
