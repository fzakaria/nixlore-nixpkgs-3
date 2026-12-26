From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] stalwart_1.spam-filter: 3.0.7 -> 3.0.8
Date: Sat, 26 Dec 2026 20:32:35 +0000
Message-ID: <607759.patch.67e00321917f@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/67e00321917f06c28bfa11d7e6d429923ebd3d34
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/spam-filter/compare/v3.0.7...v3.0.8
* changelog: https://github.com/stalwartlabs/spam-filter/releases/tag/v3.0.8
---
 pkgs/by-name/st/stalwart_1/spam-filter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/spam-filter.nix b/pkgs/by-name/st/stalwart_1/spam-filter.nix
index 1025cd314fd7..a430826d53d6 100644
--- a/pkgs/by-name/st/stalwart_1/spam-filter.nix
+++ b/pkgs/by-name/st/stalwart_1/spam-filter.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "spam-filter";
-  version = "3.0.7";
+  version = "3.0.8";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "spam-filter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KDuAD76GLbsbhzGhuvwpkrSVoLmuzIA6afW46au0aTc=";
+    hash = "sha256-CwidlnVMa6AsfAg/wVc+SxgsR2CfsoKUDlU+o/s8EaY=";
   };
 
   __structuredAttrs = true;
