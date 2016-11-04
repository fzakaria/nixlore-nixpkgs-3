From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] v17.3 -> v18
Date: Fri, 04 Nov 2016 05:37:49 +0000
Message-ID: <20147.patch.8aabee2f106f@nixpkgs.nixlore.dev>
In-Reply-To: <20147@nixpkgs.nixlore.dev>
References: <20147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20147/commits/8aabee2f106f2283cf14c92ca524767a7b0336d3
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cjdns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/cjdns/default.nix b/pkgs/tools/networking/cjdns/default.nix
index 32cf5750c6a4..4f12c9f6d3d8 100644
--- a/pkgs/tools/networking/cjdns/default.nix
+++ b/pkgs/tools/networking/cjdns/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, nodejs, which, python27, utillinux }:
 
-let version = "17.3"; in
+let version = "18"; in
 stdenv.mkDerivation {
   name = "cjdns-"+version;
 
   src = fetchurl {
     url = "https://github.com/cjdelisle/cjdns/archive/cjdns-v${version}.tar.gz";
-    sha256 = "00p62y7b89y3piirpj27crprji8nh0zv7zh4mcqhzh6r39jxz4ri";
+    sha256 = "0drjnyyrxfd64m5fazljrsqjkxg3cby344n2nmqr8vgvz8gig83j";
   };
 
   buildInputs = [ which python27 nodejs ] ++
