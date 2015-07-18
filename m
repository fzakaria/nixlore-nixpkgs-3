From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/75] Stdenv shell instead of bin sh
Date: Sat, 18 Jul 2015 16:54:30 +0000
Message-ID: <8881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8881
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This targets #183.

Please review carefully, I did this without thinking too much. I also tried not to touch darwin stuff and only `.nix` files, as they are easy to patch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8881
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
