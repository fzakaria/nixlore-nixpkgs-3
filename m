From: "Badi' Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] cleanup description
Date: Wed, 28 Jan 2015 07:43:10 +0000
Message-ID: <6017.patch.4845e7b2ecec@nixpkgs.nixlore.dev>
In-Reply-To: <6017@nixpkgs.nixlore.dev>
References: <6017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6017/commits/4845e7b2ececeeac4bfefae8f09632bcd65401ef
X-GitHub-Login: paholg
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
 
