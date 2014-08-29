From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Remove useless use of undocumented submodules.
Date: Fri, 29 Aug 2014 16:30:50 +0000
Message-ID: <3864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3864
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding extra level of modules is useless and prevent proper use of properties such as mkOverride and mkOrder without clear hint of the miss-leading behaviour.  In addition, the description of such attributes belongs to a proper documentation format where it can be detailed properly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3864
base-commit: beff84c6e315fdffa96c0bbfb43b66ea9fd2c0e7
