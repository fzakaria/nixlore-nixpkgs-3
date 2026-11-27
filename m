From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-the-package-names: 2.0.2625 -> 2.0.2657
Date: Fri, 27 Nov 2026 05:30:24 +0000
Message-ID: <593974.patch.00e4f0b7442e@nixpkgs.nixlore.dev>
In-Reply-To: <593974@nixpkgs.nixlore.dev>
References: <593974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593974/commits/00e4f0b7442e6643d357e449495c0f10febee6ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/all-the-package-names/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/all-the-package-names/package.nix b/pkgs/by-name/al/all-the-package-names/package.nix
index 2e4c5be8e8e3..803983255063 100644
--- a/pkgs/by-name/al/all-the-package-names/package.nix
+++ b/pkgs/by-name/al/all-the-package-names/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "all-the-package-names";
-  version = "2.0.2625";
+  version = "2.0.2657";
 
   src = fetchFromGitHub {
     owner = "nice-registry";
     repo = "all-the-package-names";
     tag = "v${version}";
-    hash = "sha256-nv0mP7WQnSx43Ofb72vvP5WCI0C/ZD/sDkPPpps4rqs=";
+    hash = "sha256-bmNZ83PqSVbSk1wEA6OzfrxVud6e2wVK5cWn8GwbBM4=";
   };
 
-  npmDepsHash = "sha256-LnXdTgVRMONAwZwvoFcQvjgMNbk5ibQ3/5ISWhFM59I=";
+  npmDepsHash = "sha256-w3AWO0lU4VJwsq410LwALha6eJnnlnNvLavbu20tVXQ=";
 
   passthru.updateScript = nix-update-script { };
 
