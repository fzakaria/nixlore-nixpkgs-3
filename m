From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idrisPackages.bi: 2018-01-17 -> 2018-06-25
Date: Tue, 26 Jun 2018 16:41:47 +0000
Message-ID: <42621.patch.9e322326d71a@nixpkgs.nixlore.dev>
In-Reply-To: <42621@nixpkgs.nixlore.dev>
References: <42621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42621/commits/9e322326d71a3d398d3ec8f7615708a04ffffaca
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/bi.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/idris-modules/bi.nix b/pkgs/development/idris-modules/bi.nix
index fb43fbf209bb..47a81a066769 100644
--- a/pkgs/development/idris-modules/bi.nix
+++ b/pkgs/development/idris-modules/bi.nix
@@ -8,15 +8,15 @@
 }:
 build-idris-package  {
   name = "bi";
-  version = "2018-01-17";
+  version = "2018-06-25";
 
   idrisDeps = [ prelude contrib pruviloj ];
 
   src = fetchFromGitHub {
     owner = "sbp";
     repo = "idris-bi";
-    rev = "8ab40bc482ca948ac0f6ffb5b4c545a73688dd3a";
-    sha256 = "1lra945q2d6anwzjs94srprqj867lrz66rsns08p8828vg55fv97";
+    rev = "6bd90fb30b06ab02438efb5059e2fc699fdc7787";
+    sha256 = "1px550spigl8k1m1r64mjrw7qjvipa43xy95kz1pb5ibmy84d6r3";
   };
 
   meta = {
