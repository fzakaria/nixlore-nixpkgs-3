From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komari-agent: 1.6.20 -> 1.7.0
Date: Tue, 22 Dec 2026 01:34:30 +0000
Message-ID: <605801.patch.fab4e6116c23@nixpkgs.nixlore.dev>
In-Reply-To: <605801@nixpkgs.nixlore.dev>
References: <605801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605801/commits/fab4e6116c239702560d53f50d30a22c83753832
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komari-agent/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/komari-agent/package.nix b/pkgs/by-name/ko/komari-agent/package.nix
index acf7b1252072..90432c29a52f 100644
--- a/pkgs/by-name/ko/komari-agent/package.nix
+++ b/pkgs/by-name/ko/komari-agent/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "komari-agent";
-  version = "1.6.20";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "komari-monitor";
     repo = "komari-agent";
     tag = finalAttrs.version;
-    hash = "sha256-MLTQZHB19o662xiYLoAEw5O11UaccwiFq5R4Hs1Tk7k=";
+    hash = "sha256-EyxQiX0Arv5MrFtP6/UeKtzL1oXopCIHD5JsYQZ8WqI=";
   };
 
-  vendorHash = "sha256-Pj2uk9SrxfMrQ4NOztHFjBkrrQQa41WhX+XfNbEwzfQ=";
+  vendorHash = "sha256-bTSr1USO0GAqngBl2C4fSGO+ysNk3R/2xmVSN831gtU=";
 
   ldflags = [
     "-s"
