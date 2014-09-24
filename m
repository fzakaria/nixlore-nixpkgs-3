From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] KDE 4.14.1
Date: Wed, 24 Sep 2014 21:55:34 +0000
Message-ID: <4265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4265
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my initial attempt of KDE 4.14.
It is based on https://nixos.org/wiki/How_to_upgrade_KDE and https://github.com/NixOS/nixpkgs/pull/3054 . Some commits are the same except for 4.14.
Currently it all builds, and things seem to work to some degree (only tried running a few programs).

TBD Telepathy update (check the commits in the referenced pull request). I didn't do this in fear of breaking KDE 4.12.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4265
base-commit: 46802fb67d8c0fcc4f33cbb9cf6a37d248a8b403
