From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] pythonPackages: use PyPI sources
Date: Sat, 23 Apr 2016 14:51:24 +0000
Message-ID: <14927.patch.377ebe2ce6a2@nixpkgs.nixlore.dev>
In-Reply-To: <14927@nixpkgs.nixlore.dev>
References: <14927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14927/commits/377ebe2ce6a2206b5c07aa97bde7e22121e00b72
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/matplotlib/default.nix     |    8 +-
 pkgs/development/python-modules/numpy.nix     |    2 +-
 .../python-modules/pypi-packages.txt          |   81 +
 .../python-modules/pypi-sources.json          | 7476 +++++++++++++++++
 pkgs/development/python-modules/scipy.nix     |    2 +-
 pkgs/top-level/python-packages.nix            |  675 +-
 6 files changed, 7660 insertions(+), 584 deletions(-)

[nixlore: this patch is 451491 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
diff --git a/pkgs/development/python-modules/numpy.nix b/pkgs/development/python-modules/numpy.nix
diff --git a/pkgs/development/python-modules/pypi-packages.txt b/pkgs/development/python-modules/pypi-packages.txt
diff --git a/pkgs/development/python-modules/pypi-sources.json b/pkgs/development/python-modules/pypi-sources.json
diff --git a/pkgs/development/python-modules/scipy.nix b/pkgs/development/python-modules/scipy.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/377ebe2ce6a2206b5c07aa97bde7e22121e00b72.patch
