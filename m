From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] xml-security-c: remove openssl 1.0.2 pinning
Date: Thu, 02 Feb 2017 00:58:15 +0000
Message-ID: <22357.patch.db82d3eb1d25@nixpkgs.nixlore.dev>
In-Reply-To: <22357@nixpkgs.nixlore.dev>
References: <22357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22357/commits/db82d3eb1d2520483dd504239b93d67e6576afe2
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d4fc67a1f35d..39831241505e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13978,9 +13978,7 @@ in
 
   xmlsec = callPackage ../development/libraries/xmlsec { };
 
-  xml-security-c = callPackage ../development/libraries/xml-security-c {
-    openssl = openssl_1_0_2;
-  };
+  xml-security-c = callPackage ../development/libraries/xml-security-c { };
 
   xml-tooling-c = callPackage ../development/libraries/xml-tooling-c { };
 
