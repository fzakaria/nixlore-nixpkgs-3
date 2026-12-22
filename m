From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iloader: 2.4.4 -> 2.4.5
Date: Tue, 22 Dec 2026 07:34:05 +0000
Message-ID: <605893.patch.2e934d20683b@nixpkgs.nixlore.dev>
In-Reply-To: <605893@nixpkgs.nixlore.dev>
References: <605893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605893/commits/2e934d20683b9091ec8b139cf3c4a61ae8e0f17d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/iloader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/il/iloader/package.nix b/pkgs/by-name/il/iloader/package.nix
index dc4ac07c2033..e58951003911 100644
--- a/pkgs/by-name/il/iloader/package.nix
+++ b/pkgs/by-name/il/iloader/package.nix
@@ -24,13 +24,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "iloader";
-  version = "2.4.4";
+  version = "2.4.5";
 
   src = fetchFromGitHub {
     owner = "nab138";
     repo = "iloader";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jaAu0xVx+32UOczqWsI5LGny7P+7lIAtCCiWMe0Vd0Y=";
+    sha256 = "sha256-SRm/9ruq25yREaurbCgB5MTkUfISLAGAONbSFdAwHeM=";
   };
 
   nodeModules = stdenv.mkDerivation {
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = "src-tauri";
-  cargoHash = "sha256-cztFbtAVDzFvDnlzyssv+Lf4QcVH+OwZypTz3ByXarg=";
+  cargoHash = "sha256-6DfYuR102Bu/+Eyca8urd/65jIHytvlqZYwsTrf+4Pk=";
 
   doCheck = false;
 
