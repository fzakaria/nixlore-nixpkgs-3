From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Reduce hydra errors
Date: Wed, 13 May 2015 11:57:38 +0000
Message-ID: <7830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7830
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this patchset, hydra can set the `NIXPKGS_NO_THROW_ON_BROKEN_OR_UNFREE` env var to `1` to remove the evaluation errors resulting from nixpkgs unfree/broken/disabled logic.

cc @edolstra for stdenv stuff, @domenkozar for python stuff.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7830
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
