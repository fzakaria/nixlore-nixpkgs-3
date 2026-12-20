From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nirimod: 0-unstable-2026-11-13 -> 0-unstable-2026-12-10
Date: Sun, 20 Dec 2026 09:17:38 +0000
Message-ID: <604999.patch.0b4ba453869b@nixpkgs.nixlore.dev>
In-Reply-To: <604999@nixpkgs.nixlore.dev>
References: <604999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604999/commits/0b4ba453869ba875cf6116488a57a423561b2914
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nirimod/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nirimod/package.nix b/pkgs/by-name/ni/nirimod/package.nix
index 12d7db60a6ce..97a34aeef122 100644
--- a/pkgs/by-name/ni/nirimod/package.nix
+++ b/pkgs/by-name/ni/nirimod/package.nix
@@ -13,14 +13,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "nirimod";
-  version = "0-unstable-2026-11-13";
+  version = "0-unstable-2026-12-10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "srinivasr";
     repo = "nirimod";
-    rev = "cacb543eabeb09f5a43a48cc764001294e3903b6";
-    hash = "sha256-L0QZoMtwhpEXYtKU4N5tQgtBWSqzyo6U0D0FrJmZcgQ=";
+    rev = "1638dca9e4193ae62dfae579c5855cb1d29bd6f1";
+    hash = "sha256-22b9d4G2kTI1tvjI6v2I/JKVl3YlFoV4+3elj2GRYCw=";
   };
 
   build-system = [ python3Packages.hatchling ];
