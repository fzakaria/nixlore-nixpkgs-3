From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beancount: Fix and use python 3.4 instead of 3.5
Date: Sat, 28 May 2016 11:43:52 +0000
Message-ID: <15773.patch.3d66f1b6115e@nixpkgs.nixlore.dev>
In-Reply-To: <15773@nixpkgs.nixlore.dev>
References: <15773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15773/commits/3d66f1b6115ebf0b4ab1acd74dffdd1a33fd4480
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 40bbe2843113..956000852edb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14940,7 +14940,7 @@ in
   bastet = callPackage ../games/bastet {};
 
   beancount = callPackage ../applications/office/beancount {
-      pythonPackages = python3Packages;
+      pythonPackages = python34Packages;
   };
 
   beret = callPackage ../games/beret { };
