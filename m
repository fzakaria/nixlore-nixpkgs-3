From: "HaoZeke" <rohit.goswami@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] minuet: Add myself as a maintainer
Date: Sun, 10 Feb 2019 15:21:42 +0000
Message-ID: <55521.patch.3f2e5f723e82@nixpkgs.nixlore.dev>
In-Reply-To: <55521@nixpkgs.nixlore.dev>
References: <55521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55521/commits/3f2e5f723e82b59b8f003201da7777ef3c631f0b
X-GitHub-Login: HaoZeke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/minuet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/minuet.nix b/pkgs/applications/kde/minuet.nix
index f711f759272c..cd98d56b86dd 100644
--- a/pkgs/applications/kde/minuet.nix
+++ b/pkgs/applications/kde/minuet.nix
@@ -9,7 +9,7 @@ mkDerivation {
   name = "minuet";
   meta = with lib; {
     license = with licenses; [ lgpl21 gpl3 ];
-    maintainers = with maintainers; [ peterhoeg ];
+    maintainers = with maintainers; [ peterhoeg HaoZeke ];
   };
 
   nativeBuildInputs = [ extra-cmake-modules gettext kdoctools python qtdeclarative ];
