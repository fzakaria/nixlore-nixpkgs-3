From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] supporting pandas on osx, added test suite
Date: Sat, 30 May 2015 21:41:22 +0000
Message-ID: <8079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8079
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Adds a few additional dependencies to pandas (scipy, numexpr, bottleneck etc) which are listed as optional but are useful to have, providing either performance gains or additional functionality. 
- Can now support OSX as a platform
- Running the test suite, minus a few problematic modules.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8079
base-commit: a714ddcbd588432906497347b9613b6a32fca920
