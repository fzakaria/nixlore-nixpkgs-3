From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] truecrypt: update source url
Date: Tue, 02 Aug 2016 19:18:53 +0000
Message-ID: <17456.patch.9c4b23ba11fe@nixpkgs.nixlore.dev>
In-Reply-To: <17456@nixpkgs.nixlore.dev>
References: <17456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17456/commits/9c4b23ba11fe6bc1f965195864fa85a3e3afb984
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/truecrypt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/truecrypt/default.nix b/pkgs/applications/misc/truecrypt/default.nix
index 19fa85b279c6..728bb6d4d633 100644
--- a/pkgs/applications/misc/truecrypt/default.nix
+++ b/pkgs/applications/misc/truecrypt/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
   builder = ./builder.sh;
 
   src = fetchurl {
-    url = http://fossies.org/unix/misc/TrueCrypt-7.1a-Source.tar.gz;
+    url = https://fossies.org/linux/misc/old/TrueCrypt-7.1a-Source.tar.gz;
     sha1 = "d43e0dbe05c04e316447d87413c4f74c68f5de24";
   };
 
