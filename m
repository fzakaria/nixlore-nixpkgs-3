From: "Suvash Thapaliya" <suvash@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sops: 2.0.8 -> 3.0.2
Date: Wed, 21 Feb 2018 15:44:06 +0000
Message-ID: <35277.patch.19f427407690@nixpkgs.nixlore.dev>
In-Reply-To: <35277@nixpkgs.nixlore.dev>
References: <35277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35277/commits/19f4274076908ea52c07b85ff5e199f0016a4479
X-GitHub-Login: suvash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Mozilla Sops to the latest version
---
 pkgs/tools/security/sops/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/sops/default.nix b/pkgs/tools/security/sops/default.nix
index 79753305c592..26faf2c730c6 100644
--- a/pkgs/tools/security/sops/default.nix
+++ b/pkgs/tools/security/sops/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "sops-${version}";
-  version = "2.0.8";
+  version = "3.0.2";
 
   goPackagePath = "go.mozilla.org/sops";
 
@@ -10,7 +10,7 @@ buildGoPackage rec {
     rev = version;
     owner = "mozilla";
     repo = "sops";
-    sha256 = "0kawnp24i3r981hz6apfwhgp71002vjq7ir54arq0zkssmykms1c";
+    sha256 = "0zszlb35cmw9j9dg1bpcbwxwh094wcfxhas4ns58jp5n79rqwv9i";
   };
 
   meta = with stdenv.lib; {
