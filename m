From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Factorio needs bumping on the 17.03 line.
Date: Tue, 01 Aug 2017 20:21:49 +0000
Message-ID: <27855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27855
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Factorio has been bumped to 0.15.31 on master, but it's still 0.15.30 in the release branch.

This is a problem on two counts:
- There's a big security issue on 0.15.30: https://security.gerhardt.link/RCE-in-Factorio/
- The 0.15.30 download has been removed so any build using it will break.

Would some kind soul please push the update to the release branch?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27855
