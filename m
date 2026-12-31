From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.lomiri-schemas: 0.1.13 -> 0.1.14
Date: Thu, 31 Dec 2026 17:36:20 +0000
Message-ID: <609906.patch.b80a71712abd@nixpkgs.nixlore.dev>
In-Reply-To: <609906@nixpkgs.nixlore.dev>
References: <609906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609906/commits/b80a71712abd4845296f10d54e058826292f9e4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/data/lomiri-schemas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/data/lomiri-schemas/default.nix b/pkgs/desktops/lomiri/data/lomiri-schemas/default.nix
index 44baf13dc8c1..a992b6c8264d 100644
--- a/pkgs/desktops/lomiri/data/lomiri-schemas/default.nix
+++ b/pkgs/desktops/lomiri/data/lomiri-schemas/default.nix
@@ -14,13 +14,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lomiri-schemas";
-  version = "0.1.13";
+  version = "0.1.14";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lomiri-schemas";
     tag = finalAttrs.version;
-    hash = "sha256-Mc58ZXLFbJ+52hZkKpymnWFgjuDYSU2K2Xlgi+B69Rw=";
+    hash = "sha256-GUFiaRNmo4HyzoFzPJkHIYjDefa9AVBO8OHXtinbD/0=";
   };
 
   strictDeps = true;
