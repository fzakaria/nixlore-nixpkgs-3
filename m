From: "Simon Lackerbauer" <simon@lackerbauer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfmod: fix build by using current mono514
Date: Tue, 18 Dec 2018 13:48:28 +0000
Message-ID: <52484.patch.b356ddafadfd@nixpkgs.nixlore.dev>
In-Reply-To: <52484@nixpkgs.nixlore.dev>
References: <52484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52484/commits/b356ddafadfd5d6ff4e3d676426d58e310eca77c
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b3ce642bb9c..99159cc941cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4783,7 +4783,7 @@ in
 
   fmodex = callPackage ../games/zandronum/fmod.nix { };
 
-  pdfmod = callPackage ../applications/misc/pdfmod { mono = mono4; };
+  pdfmod = callPackage ../applications/misc/pdfmod { mono = mono514; };
 
   pdf-quench = callPackage ../applications/misc/pdf-quench { };
 
