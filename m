From: "Antono Vasiljev" <self@antono.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] sha256 in base32 format
Date: Fri, 22 Jun 2012 22:57:40 +0000
Message-ID: <19.patch.b5b9b0371c6d@nixpkgs.nixlore.dev>
In-Reply-To: <19@nixpkgs.nixlore.dev>
References: <19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19/commits/b5b9b0371c6d8cfaffbe6c3f19b489f6d226f03f
X-GitHub-Login: antono
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/ubuntu-font-family/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/ubuntu-font-family/default.nix b/pkgs/data/fonts/ubuntu-font-family/default.nix
index 81222938ad3b..f7f5e6d3fb53 100644
--- a/pkgs/data/fonts/ubuntu-font-family/default.nix
+++ b/pkgs/data/fonts/ubuntu-font-family/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = http://font.ubuntu.com/download/ubuntu-font-family-0.80.zip;
-    sha256 = "107170099bbc3beae8602b97a5c423525d363106c3c24f787d43e09811298e4c";
+    sha256 = "0k4f548riq23gmw4zhn30qqkcpaj4g2ab5rbc3lflfxwkc4p0w8h";
   };
 
   installPhase =
