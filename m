From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-generator-cli: 7.27.0 -> 7.28.0
Date: Mon, 14 Dec 2026 05:04:49 +0000
Message-ID: <602185.patch.33f9ea6ba81d@nixpkgs.nixlore.dev>
In-Reply-To: <602185@nixpkgs.nixlore.dev>
References: <602185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602185/commits/33f9ea6ba81defd854748ef1055da2c26c605571
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-generator-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
index a41b42ab7c86..a7e1d3535a3e 100644
--- a/pkgs/by-name/op/openapi-generator-cli/package.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/package.nix
@@ -30,7 +30,7 @@ let
       "jdk.unsupported"
     ];
   };
-  version = "7.27.0";
+  version = "7.28.0";
   mainProgram = "openapi-generator-cli";
   this = maven.buildMavenPackage {
     inherit version;
@@ -41,7 +41,7 @@ let
       owner = "OpenAPITools";
       repo = "openapi-generator";
       tag = "v${version}";
-      hash = "sha256-NGTwKOdFt4dOCng2TO8G2Gc+4cgxPRxVWyHriL92VxU=";
+      hash = "sha256-eCJOfU1d5jmHrZnYMPZPLvqnUPOIeU0f5h5VAWPa8Pk=";
     };
 
     patches = [
@@ -52,7 +52,7 @@ let
       })
     ];
 
-    mvnHash = "sha256-Ww7ir2YSARXAWiHzW+UZttjeMylCILkhLFFAwuhjB00=";
+    mvnHash = "sha256-FKdBKClDhaaoyQrHvVWmNE8FwnVk1LC4csee+RszO80=";
     mvnParameters = "-Duser.home=$TMPDIR";
     doCheck = false;
 
