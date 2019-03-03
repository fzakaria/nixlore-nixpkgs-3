From: "HaoZeke" <rohit.goswami@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/75] minuet: Add myself as a maintainer
Date: Sun, 03 Mar 2019 08:36:35 +0000
Message-ID: <56772.patch.3f2e5f723e82@nixpkgs.nixlore.dev>
In-Reply-To: <56772@nixpkgs.nixlore.dev>
References: <56772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56772/commits/3f2e5f723e82b59b8f003201da7777ef3c631f0b
X-GitHub-Login: FRidh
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
