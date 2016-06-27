From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gobjc: remove from all-packages (unused)
Date: Mon, 27 Jun 2016 17:26:07 +0000
Message-ID: <16556.patch.892f743a7fc5@nixpkgs.nixlore.dev>
In-Reply-To: <16556@nixpkgs.nixlore.dev>
References: <16556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16556/commits/892f743a7fc50032a173f0a2d247311fff92d7a7
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3a503615851..54204a094423 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4466,13 +4466,6 @@ in
     profiledCompiler = false;
   });
 
-  gobjc = wrapCC (gcc.cc.override {
-    name = "gobjc";
-    langObjC = true;
-    langObjCpp = true;
-    profiledCompiler = false;
-  });
-
   gcj = gcj49;
   gcj49 = wrapCC (gcc49.cc.override {
     name = "gcj";
