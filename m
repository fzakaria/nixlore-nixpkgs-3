From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cedar: 4.15.0 -> 4.16.0
Date: Thu, 17 Dec 2026 13:01:09 +0000
Message-ID: <603763.patch.63542b4576fb@nixpkgs.nixlore.dev>
In-Reply-To: <603763@nixpkgs.nixlore.dev>
References: <603763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603763/commits/63542b4576fbc1468c4c69d6f0b7207a85c9b4bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cedar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cedar/package.nix b/pkgs/by-name/ce/cedar/package.nix
index be84e37087b2..9f4b47831fe5 100644
--- a/pkgs/by-name/ce/cedar/package.nix
+++ b/pkgs/by-name/ce/cedar/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cedar";
-  version = "4.15.0";
+  version = "4.16.0";
 
   src = fetchFromGitHub {
     owner = "cedar-policy";
     repo = "cedar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m0BOFDKmfjAV07AUsEWcHJmZuYnTg8UDPBX6aGWkSw8=";
+    hash = "sha256-CFXkwcLAPaGCp/oFpf6/BF/q2Z3Eb72hrfdb021g3Z0=";
   };
 
-  cargoHash = "sha256-AwIPsUYhEXWf/iS2cX44xoZ19LmPI0vfuRyFuTAklX4=";
+  cargoHash = "sha256-kiCJ2ouq2F0uhufFA0djWoYC21j55e/XuhIbFytFdnI=";
 
   cargoBuildFlags = [
     "--bin"
