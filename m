From: "James Cook" <james.cook@utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fixed tinc license.
Date: Fri, 18 Jan 2013 06:55:41 +0000
Message-ID: <269.patch.3066f86e0dcd@nixpkgs.nixlore.dev>
In-Reply-To: <269@nixpkgs.nixlore.dev>
References: <269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269/commits/3066f86e0dcd4629204e9643dfe6d67afb7c8269
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tinc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/tinc/default.nix b/pkgs/tools/networking/tinc/default.nix
index dadadc085205..b42b364f605b 100644
--- a/pkgs/tools/networking/tinc/default.nix
+++ b/pkgs/tools/networking/tinc/default.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
       authentication, compression and ethernet bridging.
     '';
     homepage="http://www.tinc-vpn.org/";
-    license = "gpl2Plus";
+    license = stdenv.lib.licenses.gpl2;
   };
 }
