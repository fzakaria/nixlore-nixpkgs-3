From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] layerx: 1.6.4 -> 1.7.0
Date: Mon, 28 Dec 2026 06:01:30 +0000
Message-ID: <608359.patch.00ed09e67f71@nixpkgs.nixlore.dev>
In-Reply-To: <608359@nixpkgs.nixlore.dev>
References: <608359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608359/commits/00ed09e67f71743ab6fd58a8f3628bd492b40672
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/layerx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/layerx/package.nix b/pkgs/by-name/la/layerx/package.nix
index a95b68b79832..0f6034d74856 100644
--- a/pkgs/by-name/la/layerx/package.nix
+++ b/pkgs/by-name/la/layerx/package.nix
@@ -10,17 +10,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "layerx";
-  version = "1.6.4";
+  version = "1.7.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deveshctl";
     repo = "layerx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JHp6LAE/e63jHPxuSSi2qdrXyLuQEr+8BQq+O0Fi1To=";
+    hash = "sha256-owhyETgubSQbEhmjCJJY05s4Jz4qaISN7qvNvJw6Re4=";
   };
 
-  vendorHash = "sha256-j79xFXZ5TsjaTs8WJfmiWDf3tIX0mrxLOmkZjl7NewM=";
+  vendorHash = "sha256-xyEz8IeD5yU5BqEceGbzLCIRWOHTRiniwUVOak5y2iA=";
 
   ldflags = [
     "-s"
