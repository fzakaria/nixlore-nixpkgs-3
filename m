From: "indium114" <indium114@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mindustry: 160.8 -> 160.9
Date: Tue, 22 Dec 2026 12:36:56 +0000
Message-ID: <605970.patch.0dc488634b78@nixpkgs.nixlore.dev>
In-Reply-To: <605970@nixpkgs.nixlore.dev>
References: <605970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605970/commits/0dc488634b7883fc8e747339b900d7f9c42697f8
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mindustry/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
index fb2f3a067236..72f1a21d309b 100644
--- a/pkgs/by-name/mi/mindustry/package.nix
+++ b/pkgs/by-name/mi/mindustry/package.nix
@@ -38,7 +38,7 @@
 
 let
   pname = "mindustry";
-  version = "160.8";
+  version = "160.9";
   buildVersion = makeBuildVersion version;
 
   jdk = jdk17;
@@ -48,14 +48,14 @@ let
     owner = "Anuken";
     repo = "Mindustry";
     tag = "v${version}";
-    hash = "sha256-ZpLUzYogaUehv1dOTfNAC7xqJ6zjxLTtyqHh+OM1FHY=";
+    hash = "sha256-ncferVBc3xbvwAlkwyID8SNZibL8MLhSqbphO/7dyog=";
   };
   Arc = fetchFromGitHub {
     name = "Arc-source";
     owner = "Anuken";
     repo = "Arc";
     tag = "v${version}";
-    hash = "sha256-Pg/oO5Ur0RuDvYxtJy/zialDtXvxbbnSloemad/6q80=";
+    hash = "sha256-iHsYtLBhSJSXiGC5gaA2PbqwGQwEjo7OAcGkydGpDNs=";
   };
   soloud = fetchFromGitHub {
     owner = "Anuken";
