From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixUnstable: bump to 2016-11-28
Date: Sun, 09 Oct 2016 15:43:40 +0000
Message-ID: <19396.patch.2f5f5a50232c@nixpkgs.nixlore.dev>
In-Reply-To: <19396@nixpkgs.nixlore.dev>
References: <19396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19396/commits/2f5f5a50232c927efc6b9835c848d5aab02f72d1
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 71938e37bfed..05a365426058 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -97,10 +97,10 @@ in rec {
   };
 
   nixUnstable = lib.lowPrio (common rec {
-    name = "nix-1.12pre4523_3b81b26";
+    name = "nix-2016-11-22";
     src = fetchurl {
-      url = "http://hydra.nixos.org/build/33598573/download/4/${name}.tar.xz";
-      sha256 = "0469zv09m85824w4vqj2ag0nciq51xvrvsys7bd5v4nrxihk9991";
+      url = "https://static.domenkozar.com/nix-1.12pre4892_215b70f.tar.xz";
+      sha256 = "0vi43zl25xygcvcfpa5wjk8vj0ll52m43fmycpx158yi28ry0ax8";
     };
   });
 
