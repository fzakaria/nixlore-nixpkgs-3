From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bump SFML to version 2.2, and update MARS game
Date: Sun, 19 Apr 2015 20:48:45 +0000
Message-ID: <7468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7468
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of SFML was really old, so I bumped it up to 2.2.

I kept the old "sfml_git" target for compatibility because it's used by some other derivations aswell. I changed the default.nix to 2.2, however.

(This is a retry after a fail on my part in #7451)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7468
base-commit: 8eef55b0e0414672db82fa6a37d4cc8ddd58a2eb
