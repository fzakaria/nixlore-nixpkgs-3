From: "Balletie" <Balletie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/58] Bump SFML to version 2.2.
Date: Sat, 18 Apr 2015 20:32:31 +0000
Message-ID: <7451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7451
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of SFML was really old, so I bumped it up to 2.2.

I kept the old "sfml_git" target for compatibility because it's used by some other derivations aswell. I changed the default to 2.2, however.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7451
base-commit: 74214d6eee302ed342f6118d169589949a735ad5
