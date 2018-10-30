From: "volth" <volth@volth.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] [cpan2nix] perlPackages.MouseXConfigFromFile: cleanup
Date: Tue, 30 Oct 2018 07:54:57 +0000
Message-ID: <49439.patch.09b526a0f689@nixpkgs.nixlore.dev>
In-Reply-To: <49439@nixpkgs.nixlore.dev>
References: <49439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49439/commits/09b526a0f68922beea73471ddad38bbd48604e70
X-GitHub-Login: vidurathegeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 59ea46c1ca35..aa756c9a0945 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -9942,7 +9942,7 @@ let self = _self // overrides; _self = with self; {
       sha256 = "921b31cb13fc1f982a602f8e23815b7add23a224257e43790e287504ce879534";
     };
     buildInputs = [ TestUseAllModules ];
-    propagatedBuildInputs = [ Mouse MouseXTypesPathClass ];
+    propagatedBuildInputs = [ MouseXTypesPathClass ];
     meta = {
       description = "An abstract Mouse role for setting attributes from a configfile";
       license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
