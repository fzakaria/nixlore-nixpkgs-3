From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r-statmod: Add libiconv to buildInputs
Date: Fri, 15 May 2020 03:24:39 +0000
Message-ID: <87860.patch.5b3f0c4f4af7@nixpkgs.nixlore.dev>
In-Reply-To: <87860@nixpkgs.nixlore.dev>
References: <87860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87860/commits/5b3f0c4f4af71ef702b3f2cdd5ebb8a4d442ac00
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 9ebd0e2b1d79..da42a5dd8200 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -445,6 +445,7 @@ let
     ucminf = [ pkgs.libiconv ];
     glmnet = [ pkgs.libiconv ];
     mvtnorm = [ pkgs.libiconv ];
+    statmod = [ pkgs.libiconv ];
   };
 
   packagesRequireingX = [
