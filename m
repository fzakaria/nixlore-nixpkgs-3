From: "Badi' Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cleanup description
Date: Sat, 24 Jan 2015 22:12:43 +0000
Message-ID: <5940.patch.4544cdc5088c@nixpkgs.nixlore.dev>
In-Reply-To: <5940@nixpkgs.nixlore.dev>
References: <5940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5940/commits/4544cdc5088c9c1b2821d59102f38e273cf18090
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/mendeley/mendeley.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/mendeley/mendeley.nix b/pkgs/applications/office/mendeley/mendeley.nix
index 8074f57e75ac..0ef157f82b06 100644
--- a/pkgs/applications/office/mendeley/mendeley.nix
+++ b/pkgs/applications/office/mendeley/mendeley.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = http://www.mendeley.com;
-    description = "Mendeley is a free reference manager and academic social network.";
+    description = "A reference manager and academic social network";
     license = stdenv.lib.licenses.unfree;
   };
 
