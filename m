From: "David Tulig" <david.tulig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio: 1.2.2.0 -> 1.4.0.10
Date: Mon, 12 Oct 2015 01:06:14 +0000
Message-ID: <10338.patch.a96b35b4ce1c@nixpkgs.nixlore.dev>
In-Reply-To: <10338@nixpkgs.nixlore.dev>
References: <10338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10338/commits/a96b35b4ce1c1a80e65d0d9ce47b8c9db5a432fc
X-GitHub-Login: dtulig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/idea/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/idea/default.nix b/pkgs/applications/editors/idea/default.nix
index 8824711fec65..1148e1ca6cb9 100644
--- a/pkgs/applications/editors/idea/default.nix
+++ b/pkgs/applications/editors/idea/default.nix
@@ -212,14 +212,14 @@ in
 
   android-studio = buildAndroidStudio rec {
     name = "android-studio-${version}";
-    version = "1.2.2.0";
-    build = "141.1980579";
+    version = "1.4.0.10";
+    build = "141.2288178";
     description = "Android development environment based on IntelliJ IDEA";
     license = stdenv.lib.licenses.asl20;
     src = fetchurl {
       url = "https://dl.google.com/dl/android/studio/ide-zips/${version}" +
             "/android-studio-ide-${build}-linux.zip";
-      sha256 = "08bayp2kxxg0zdmd1rcfg89g80wmwxf56fzmk5xkz1qg6s9b98a6";
+      sha256 = "04zzzk6xlvzip6klxvs4zz2wyfyn3w9b5jwilzbqjidiz2d3va57";
     };
   };
 
