From: "linquize" <linquize@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cppcheck: Build the cfg files
Date: Thu, 08 May 2014 12:37:50 +0000
Message-ID: <2572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2572
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before that, cppcheck failed.
Failed to load std.cfg. Your Cppcheck installation is broken, please re-install. The Cppcheck binary was compiled without CFGDIR set.

So, make it with CFGDIR and copy cfg files to output.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2572
base-commit: 313900d8194f6e410a8db2ac0a4fefd41bf8e8f2
