From: "MetaDark" <kira.bruneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlab: init at 1.6.0
Date: Sat, 09 Nov 2019 02:01:58 +0000
Message-ID: <73087.patch.a4e600e9d3d9@nixpkgs.nixlore.dev>
In-Reply-To: <73087@nixpkgs.nixlore.dev>
References: <73087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73087/commits/a4e600e9d3d9bf4f06951278b1bdf36f5b037df0
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages-v10.json      |    1 +
 .../node-packages/node-packages-v10.nix       | 4034 +++++++++++------
 .../node-packages/node-packages-v12.nix       |   10 +-
 .../node-packages/node-packages-v13.nix       |   10 +-
 .../tools/misc/texlab/citeproc/package.json   |   31 +
 .../texlab/citeproc/update-package.json.sh    |   14 +
 .../development/tools/misc/texlab/default.nix |   39 +
 pkgs/top-level/all-packages.nix               |    5 +
 8 files changed, 2833 insertions(+), 1311 deletions(-)
 create mode 100644 pkgs/development/tools/misc/texlab/citeproc/package.json
 create mode 100755 pkgs/development/tools/misc/texlab/citeproc/update-package.json.sh
 create mode 100644 pkgs/development/tools/misc/texlab/default.nix

[nixlore: this patch is 337237 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix
diff --git a/pkgs/development/node-packages/node-packages-v13.nix b/pkgs/development/node-packages/node-packages-v13.nix
diff --git a/pkgs/development/tools/misc/texlab/citeproc/package.json b/pkgs/development/tools/misc/texlab/citeproc/package.json
diff --git a/pkgs/development/tools/misc/texlab/citeproc/update-package.json.sh b/pkgs/development/tools/misc/texlab/citeproc/update-package.json.sh
diff --git a/pkgs/development/tools/misc/texlab/default.nix b/pkgs/development/tools/misc/texlab/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a4e600e9d3d9bf4f06951278b1bdf36f5b037df0.patch
