From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remarkjs: mark as broken
Date: Sat, 11 Jun 2016 00:09:02 +0000
Message-ID: <16137.patch.3f241c172c1e@nixpkgs.nixlore.dev>
In-Reply-To: <16137@nixpkgs.nixlore.dev>
References: <16137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16137/commits/3f241c172c1e8d4d5f9350d5a5bf62037795aa6b
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/remarkjs/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/remarkjs/default.nix b/pkgs/development/web/remarkjs/default.nix
index 153b165da1e5..180fed4e8971 100644
--- a/pkgs/development/web/remarkjs/default.nix
+++ b/pkgs/development/web/remarkjs/default.nix
@@ -62,5 +62,6 @@ in stdenv.mkDerivation rec {
     maintainers = [ stdenv.lib.maintainers.rickynils ];
     platforms = stdenv.lib.platforms.linux;
     license = stdenv.lib.licenses.mit;
+    broken = true;
   };
 }
