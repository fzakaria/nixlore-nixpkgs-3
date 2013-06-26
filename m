From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python-mrbob: Make it work, update to 0.1a9 and update python-six to 1.3.0
Date: Wed, 26 Jun 2013 21:54:40 +0000
Message-ID: <681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/681
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mrbob was incorrectly packaged for being a standalone program. Six also needed an upgrade to 1.3.0, because mrbob couldn't found six.moves.input introduced in newer versions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/681
base-commit: 5ff3d841370f66c3f6099a4ed1961786dba38b35
