From: "Alexandre Peyroux" <alex@xn--wxa.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] grammalecte: doCheck true
Date: Sat, 10 Jun 2017 21:22:46 +0000
Message-ID: <26505.patch.6184f39a0f99@nixpkgs.nixlore.dev>
In-Reply-To: <26505@nixpkgs.nixlore.dev>
References: <26505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26505/commits/6184f39a0f9973f1987978be4699337e3db5f190
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 708211720a60..79a9ab8bce44 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11811,7 +11811,7 @@ in {
     name = "grammalecte";
     version = "v0.5.17";
 
-    doCheck = false;
+    doCheck = true;
     
     src = pkgs.fetchurl {
       url = "http://www.dicollecte.org/grammalecte/oxt/Grammalecte-fr-${version}.zip";
