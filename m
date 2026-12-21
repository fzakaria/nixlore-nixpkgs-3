From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alejandra: 5.0.0 -> 6.1.0
Date: Mon, 21 Dec 2026 23:28:56 +0000
Message-ID: <605762.patch.5536e7b4d7ec@nixpkgs.nixlore.dev>
In-Reply-To: <605762@nixpkgs.nixlore.dev>
References: <605762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605762/commits/5536e7b4d7ecbff4cc7e2476ef9a5353df1464fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alejandra/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alejandra/package.nix b/pkgs/by-name/al/alejandra/package.nix
index 17786df9587c..7b2ccafaea33 100644
--- a/pkgs/by-name/al/alejandra/package.nix
+++ b/pkgs/by-name/al/alejandra/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "alejandra";
-  version = "5.0.0";
+  version = "6.1.0";
 
   src = fetchFromGitHub {
     owner = "kamadorueda";
     repo = "alejandra";
     tag = finalAttrs.version;
-    hash = "sha256-GKZA9Sa4/toSoecdqJnW44xiT7TeE7yX15d65FyM8tE=";
+    hash = "sha256-CJO2R6hQXqkFpcwoIhQvyVaXXmZ/gxWg+4fG+FW5h64=";
   };
 
-  cargoHash = "sha256-4K39gE+mam2nrdwQAJi82E9h6oV1MNsnejNFTJJfU1w=";
+  cargoHash = "sha256-JveBYTyr4fnU3JVz0OvXUn845G4sn9LRL9uPMA2keuA=";
 
   passthru.tests = {
     version = testers.testVersion { package = alejandra; };
