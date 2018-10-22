From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jackett: update mono version to 5.14
Date: Mon, 22 Oct 2018 11:47:55 +0000
Message-ID: <48822.patch.2b4f74612bcd@nixpkgs.nixlore.dev>
In-Reply-To: <48822@nixpkgs.nixlore.dev>
References: <48822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48822/commits/2b4f74612bcd5d852b5ac9366d2b3a1d57ef1b78
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See details here : https://github.com/NixOS/nixpkgs/pull/48821#issuecomment-431837095

(cherry picked from commit 7a44e6e365cf959bb7ff6f4d52374ed903f63c64)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac98f9daa57e..3e865963e19a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3364,7 +3364,7 @@ with pkgs;
   jaaa = callPackage ../applications/audio/jaaa { };
 
   jackett = callPackage ../servers/jackett {
-    mono = mono5;
+    mono = mono514;
   };
 
   jade = callPackage ../tools/text/sgml/jade { };
