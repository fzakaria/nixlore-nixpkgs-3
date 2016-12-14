From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] subversion: 1.9.4 -> 1.9.5
Date: Wed, 14 Dec 2016 14:36:12 +0000
Message-ID: <21146.patch.b139b17fa881@nixpkgs.nixlore.dev>
In-Reply-To: <21146@nixpkgs.nixlore.dev>
References: <21146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21146/commits/b139b17fa88132df2c0afd9f614ca44bf2fd4448
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/subversion/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
index 034bde6911ec..1fbedcaf9d7e 100644
--- a/pkgs/applications/version-management/subversion/default.nix
+++ b/pkgs/applications/version-management/subversion/default.nix
@@ -103,15 +103,13 @@ let
   });
 
 in {
-
   subversion18 = common {
     version = "1.8.16";
     sha256 = "0imkxn25n6sbcgfldrx4z29npjprb1lxjm5fb89q4297161nx3zi";
   };
 
   subversion19 = common {
-    version = "1.9.4";
-    sha256 = "16cjkvvq628hbznkhqkppzs8nifcr7k43s5y4c32cgwqmgigjrqj";
+    version = "1.9.5";
+    sha256 = "1ramwly6p74jhb2rdm5ygxjri7jds940cilyvnsdq60xzy5cckwa";
   };
-
 }
