From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-toolbox: 3.10.0.90010 -> 3.10.1.90348
Date: Sat, 19 Dec 2026 19:58:48 +0000
Message-ID: <604776.patch.7a6092a5f5ef@nixpkgs.nixlore.dev>
In-Reply-To: <604776@nixpkgs.nixlore.dev>
References: <604776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604776/commits/7a6092a5f5ef1d54d4c7f9d8f7d75caff38605b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index 4773a48ce40a..e04afb6dcbc2 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -10,7 +10,7 @@
 
 let
   pname = "jetbrains-toolbox";
-  version = "3.10.0.90010";
+  version = "3.10.1.90348";
 
   updateScript = ./update.sh;
 
@@ -57,9 +57,9 @@ let
         aarch64 = "-arm64";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-2mfNFX9vLZCLBmiSALcFgR3KfIkqzDIcBIL76XPeIYc=";
-        aarch64-linux = "sha256-55wLOvr6byfh3wnZKdFjuo8R9tKLDPHPcX+Ozx+Ut8g=";
-        aarch64-darwin = "sha256-A+xaDOEIBAx4au9E5exfUbeNrNG1FTp4Rq8pvHKlgqs=";
+        x86_64-linux = "sha256-s0t1fTPIqEMu9RWV1NZADdqIOBzyevxA0Ah8p5CwlMQ=";
+        aarch64-linux = "sha256-wM4C8lT292KwXc6xrV5xKs7J4eacUH3yTyIGs3w3XPM=";
+        aarch64-darwin = "sha256-0GJIeZRBCz6CKzhUpYblRhZv346CsK2yfZ7vHAzxYQA=";
       };
     in
     selectKernel {
