From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdgmenumaker: 2.7 -> 2.8
Date: Fri, 01 Jan 2027 06:30:48 +0000
Message-ID: <610061.patch.90015da7a9a1@nixpkgs.nixlore.dev>
In-Reply-To: <610061@nixpkgs.nixlore.dev>
References: <610061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610061/commits/90015da7a9a1e38aadc9ee89daefbab9d429e5a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdgmenumaker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xd/xdgmenumaker/package.nix b/pkgs/by-name/xd/xdgmenumaker/package.nix
index 13e340c4a0e1..ac4ac6ba4047 100644
--- a/pkgs/by-name/xd/xdgmenumaker/package.nix
+++ b/pkgs/by-name/xd/xdgmenumaker/package.nix
@@ -13,13 +13,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "xdgmenumaker";
-  version = "2.7";
+  version = "2.8";
 
   src = fetchFromGitHub {
     owner = "gapan";
     repo = "xdgmenumaker";
     rev = finalAttrs.version;
-    sha256 = "T0idkglBloxI7q85eaC1lwibxb+gc7OJLfePjY4S32A=";
+    sha256 = "71j3MF2WIZHlBTcEBjfUqlx7sdy8if1JrnCwPt6aKRU=";
   };
 
   pyproject = false;
