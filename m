From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages: add new pypi2nix and a few generated packages
Date: Sat, 08 Mar 2014 22:54:12 +0000
Message-ID: <1903.patch.833b40622524@nixpkgs.nixlore.dev>
In-Reply-To: <1903@nixpkgs.nixlore.dev>
References: <1903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1903/commits/833b40622524dcb2e8eac48d05817ca022a8dcc8
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-overrides.json         |    8 +
 pkgs/top-level/python-overrides.nix          |   33 +
 pkgs/top-level/python-packages-generated.nix | 7116 +++++++-----------
 pkgs/top-level/python-packages.json          |  175 +-
 pkgs/top-level/python-packages.nix           |   63 +-
 5 files changed, 2696 insertions(+), 4699 deletions(-)
 create mode 100644 pkgs/top-level/python-overrides.json
 create mode 100644 pkgs/top-level/python-overrides.nix

[nixlore: this patch is 317472 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/top-level/python-overrides.json b/pkgs/top-level/python-overrides.json
diff --git a/pkgs/top-level/python-overrides.nix b/pkgs/top-level/python-overrides.nix
diff --git a/pkgs/top-level/python-packages-generated.nix b/pkgs/top-level/python-packages-generated.nix
diff --git a/pkgs/top-level/python-packages.json b/pkgs/top-level/python-packages.json
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/833b40622524dcb2e8eac48d05817ca022a8dcc8.patch
