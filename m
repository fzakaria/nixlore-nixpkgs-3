From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] echoip: 0-unstable-2026-09-05 -> 0-unstable-2026-12-29
Date: Fri, 01 Jan 2027 23:00:18 +0000
Message-ID: <610346.patch.dbfed8e9a4da@nixpkgs.nixlore.dev>
In-Reply-To: <610346@nixpkgs.nixlore.dev>
References: <610346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610346/commits/dbfed8e9a4dae6af36c037ad72d38258d73ced82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/echoip/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ec/echoip/package.nix b/pkgs/by-name/ec/echoip/package.nix
index 563000540069..002dc6d3f3ba 100644
--- a/pkgs/by-name/ec/echoip/package.nix
+++ b/pkgs/by-name/ec/echoip/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule {
   pname = "echoip";
-  version = "0-unstable-2026-09-05";
+  version = "0-unstable-2026-12-29";
 
   src = fetchFromGitHub {
     owner = "mpolden";
     repo = "echoip";
-    rev = "27646b3c4c39041baf8734063e87e71d46f53362";
-    hash = "sha256-9bcQ3zF/XaYQwyCyqS15pW84stWCvaMf6HYiZDCAGZQ=";
+    rev = "5f5f7412faa59ebed4c7b42160175715187564e0";
+    hash = "sha256-q3NZGdtM3kRznEMkkccgi09GqgMGLWhIOoUxjo68cBY=";
   };
 
   vendorHash = "sha256-gNXu1yfvJnviPDeG0oNJ9MD5R93rjEV/n8hrADi8ZnM=";
