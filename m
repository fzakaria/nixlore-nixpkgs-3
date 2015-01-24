From: "Badi' Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] restrict platforms to Linux
Date: Sat, 24 Jan 2015 22:12:46 +0000
Message-ID: <5940.patch.32670b75f3e8@nixpkgs.nixlore.dev>
In-Reply-To: <5940@nixpkgs.nixlore.dev>
References: <5940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5940/commits/32670b75f3e8da26faa3015c9c2ed0e8648f054a
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mendeley/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
index 0ef157f82b06..32123d23c5b7 100644
--- a/pkgs/applications/office/mendeley/default.nix
+++ b/pkgs/applications/office/mendeley/default.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation {
     homepage = http://www.mendeley.com;
     description = "A reference manager and academic social network";
     license = stdenv.lib.licenses.unfree;
+    platforms = stdenv.lib.platforms.linux;
   };
 
 }
