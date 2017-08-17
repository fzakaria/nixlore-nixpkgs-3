From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ncurses: 6.0 -> 6.0-20170729
Date: Thu, 17 Aug 2017 08:46:45 +0000
Message-ID: <28334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28334
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ncurses has no stable release since v6.0 which was released two years ago.
Given that even debian started using unstable weekly updates, I see no issue in doing the same.

This has been tested on my package set, but not the whole nixpkgs.
:warning: this is a small mass-rebuild.

Fixes #19785.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28334
base-commit: 9289365627ce6b82d9ec2f3029e82aa8fc93e655
