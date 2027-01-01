From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcc: 0.321.1 -> 0.322.0
Date: Fri, 01 Jan 2027 12:04:20 +0000
Message-ID: <610122.patch.451a937b3540@nixpkgs.nixlore.dev>
In-Reply-To: <610122@nixpkgs.nixlore.dev>
References: <610122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610122/commits/451a937b3540c8a2e73ef49096cb0d2141465538
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evcc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ev/evcc/package.nix b/pkgs/by-name/ev/evcc/package.nix
index 4c99918ef5e5..73e525fae64a 100644
--- a/pkgs/by-name/ev/evcc/package.nix
+++ b/pkgs/by-name/ev/evcc/package.nix
@@ -17,16 +17,16 @@
 }:
 
 let
-  version = "0.321.1";
+  version = "0.322.0";
 
   src = fetchFromGitHub {
     owner = "evcc-io";
     repo = "evcc";
     tag = version;
-    hash = "sha256-Pgb6x+j3yMR2MUtem30yhjtt3lXObMqcyrFpt0ezj7U=";
+    hash = "sha256-bfTfHSZ5moQ1X9qqyJsxNg7tRAFBin+VcmBSdt/EKVk=";
   };
 
-  vendorHash = "sha256-GvL+13/0TotffEDi+iD5o8An9VzKeNvjpcdLLlhaxTE=";
+  vendorHash = "sha256-zIMl0UX14xKqDSEPeLa1cdeErk3Yvofc3ftVEOCQaoE=";
 
   commonMeta = {
     license = lib.licenses.mit;
@@ -40,7 +40,7 @@ buildGo127Module rec {
 
   npmDeps = fetchNpmDeps {
     inherit src;
-    hash = "sha256-KyvXfTpaM3627ALhT0tHKuSR/pirXNK7HMB2zx3N9Xs=";
+    hash = "sha256-Yc5vO0aP/SEZCuqD48n+SlsAbjIoo7aArFwOkWx56rE=";
   };
 
   nativeBuildInputs = [
