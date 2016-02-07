From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildRubyGem: ensure gem versions don't get misparsed
Date: Sun, 07 Feb 2016 15:53:18 +0000
Message-ID: <12866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12866
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, every nix-env --upgrade replaces ruby with an arbitrary gem, which makes Ruby unusuable from user environments.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12866
base-commit: 75739fd05b5d646d007e4df3c94bdefb5c12845d
