From: "Sander van der Burg" <svanderburg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/28] nodePackages: regenerate with node2nix 1.6.0
Date: Thu, 28 Jun 2018 12:11:05 +0000
Message-ID: <42725.patch.7fd8dda4216e@nixpkgs.nixlore.dev>
In-Reply-To: <42725@nixpkgs.nixlore.dev>
References: <42725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42725/commits/7fd8dda4216e7e5007547175bb3729f060964a49
X-GitHub-Login: gavinrogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v6.nix          |     2 +-
 .../node-packages/composition-v8.nix          |     2 +-
 pkgs/development/node-packages/default-v6.nix |    52 +-
 pkgs/development/node-packages/default-v8.nix |    52 +-
 pkgs/development/node-packages/node-env.nix   |    81 +-
 .../node-packages/node-packages-v6.nix        | 10045 +++++++++-------
 .../node-packages/node-packages-v8.nix        |  1618 ++-
 .../web/remarkjs/node-packages.nix            |  1051 +-
 pkgs/development/web/remarkjs/nodepkgs.nix    |     2 +-
 .../node-packages-generated.nix               |  1873 ++-
 pkgs/misc/base16-builder/node-packages.nix    |     9 +-
 .../networking/airfield/node-packages.nix     |   183 +-
 pkgs/tools/networking/airfield/node.nix       |     2 +-
 pkgs/tools/package-management/nixui/nixui.nix |     2 +-
 .../nixui/node-packages.nix                   |    18 +-
 15 files changed, 7895 insertions(+), 7097 deletions(-)

[nixlore: this patch is 1260887 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v6.nix b/pkgs/development/node-packages/composition-v6.nix
diff --git a/pkgs/development/node-packages/composition-v8.nix b/pkgs/development/node-packages/composition-v8.nix
diff --git a/pkgs/development/node-packages/default-v6.nix b/pkgs/development/node-packages/default-v6.nix
diff --git a/pkgs/development/node-packages/default-v8.nix b/pkgs/development/node-packages/default-v8.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v6.nix b/pkgs/development/node-packages/node-packages-v6.nix
diff --git a/pkgs/development/node-packages/node-packages-v8.nix b/pkgs/development/node-packages/node-packages-v8.nix
diff --git a/pkgs/development/web/remarkjs/node-packages.nix b/pkgs/development/web/remarkjs/node-packages.nix
diff --git a/pkgs/development/web/remarkjs/nodepkgs.nix b/pkgs/development/web/remarkjs/nodepkgs.nix
diff --git a/pkgs/misc/base16-builder/node-packages-generated.nix b/pkgs/misc/base16-builder/node-packages-generated.nix
diff --git a/pkgs/misc/base16-builder/node-packages.nix b/pkgs/misc/base16-builder/node-packages.nix
diff --git a/pkgs/tools/networking/airfield/node-packages.nix b/pkgs/tools/networking/airfield/node-packages.nix
diff --git a/pkgs/tools/networking/airfield/node.nix b/pkgs/tools/networking/airfield/node.nix
diff --git a/pkgs/tools/package-management/nixui/nixui.nix b/pkgs/tools/package-management/nixui/nixui.nix
diff --git a/pkgs/tools/package-management/nixui/node-packages.nix b/pkgs/tools/package-management/nixui/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7fd8dda4216e7e5007547175bb3729f060964a49.patch
