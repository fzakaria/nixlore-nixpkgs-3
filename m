From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.python_magic: fix hardcode find_library("magic")
Date: Thu, 05 Nov 2015 15:04:18 +0000
Message-ID: <10836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10836
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under normal circumstances find_library will fail on nixos and therefore inclusion in another package will result in an error when starting.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10836
base-commit: 13a379cfa2620369aeadd15993e5ba12c87df089
