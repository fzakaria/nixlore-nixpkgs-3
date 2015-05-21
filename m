From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-wrapper: Wrap interpreter rather than script
Date: Thu, 21 May 2015 19:55:22 +0000
Message-ID: <7931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7931
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick implementation of an alternative approach to solving #7366. According to a post on nix-dev, the solution in d4460d130a46d05bf1178320aff2d5e5fe28f515 still causes problems.

This was written quite quickly, and it's highly unlikely that it's completely ready for a merge. So please discuss and review carefully.

@domenkozar @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7931
base-commit: 77e07fbbd952c745bea02882185951125c2515bf
