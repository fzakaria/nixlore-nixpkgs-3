From: "Uma Zalakain" <uma@gisa-elkartea.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coq-equations: 1.2-beta2-8.8 -> 1.2-8.8
Date: Wed, 07 Aug 2019 16:56:45 +0000
Message-ID: <66286.patch.40c9ebfe02d0@nixpkgs.nixlore.dev>
In-Reply-To: <66286@nixpkgs.nixlore.dev>
References: <66286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66286/commits/40c9ebfe02d027bafd486adb60649e664a5605a2
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/equations/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/coq-modules/equations/default.nix b/pkgs/development/coq-modules/equations/default.nix
index b31fcde1b80b..dd11a5c0b72d 100644
--- a/pkgs/development/coq-modules/equations/default.nix
+++ b/pkgs/development/coq-modules/equations/default.nix
@@ -15,9 +15,9 @@ let
     };
 
     "8.8" = {
-      version = "1.2beta2";
-      rev = "v1.2-beta2-8.8";
-      sha256 = "1v9asdlhhks25ngnjn4dafx7nrcc5p0lhriqckh3y79nxbgpq4lx";
+      version = "1.2";
+      rev = "v1.2-8.8";
+      sha256 = "06452fyzalz7zcjjp73qb7d6xvmqb6skljkivf8pfm55fsc8s7kx";
     };
 
     "8.9" = {
