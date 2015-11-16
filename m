From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix build of gpsbabel on i686
Date: Mon, 16 Nov 2015 21:26:44 +0000
Message-ID: <11071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11071
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 1.5.2 version of gpsbabel turns out to produce test errors on the i686 platform. This fixes the build by changing the floating point precision, this solution is inspired by the solution used by Debian.

Also enable parallel building.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11071
base-commit: ca186286d73676c3a80884279d6e4a4e238f9ef4
