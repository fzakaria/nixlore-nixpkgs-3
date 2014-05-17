From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] R: install lib/libR.so for use by other programs such as RStudio
Date: Sat, 17 May 2014 19:41:18 +0000
Message-ID: <2680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2680
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the --enable-R-shlib flag creates lib/libR.so; this lets RStudio work.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2680
base-commit: 4f27ad14a1ca4fcac1c572c7309cf6b8ef9e3d00
