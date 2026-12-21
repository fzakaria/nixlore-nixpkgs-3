From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkrev: 9.6.2 -> 9.6.3
Date: Mon, 21 Dec 2026 00:56:40 +0000
Message-ID: <605287.patch.edd5cad3fbae@nixpkgs.nixlore.dev>
In-Reply-To: <605287@nixpkgs.nixlore.dev>
References: <605287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605287/commits/edd5cad3fbae10a9037f0d48d8ec14f504bb8980
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkrev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tk/tkrev/package.nix b/pkgs/by-name/tk/tkrev/package.nix
index e3a1a6da5a96..f821d98b7eb2 100644
--- a/pkgs/by-name/tk/tkrev/package.nix
+++ b/pkgs/by-name/tk/tkrev/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tkrev";
-  version = "9.6.2";
+  version = "9.6.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/tkcvs/tkrev_${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-EDtRauiNoJDps/UHVw4tkfQ8vO5xvZehwtVzf75Hxww=";
+    sha256 = "sha256-SrGJBcZHqjK85xNmnZEWHDtBG+s9H67LepUwdJfF59I=";
   };
 
   buildInputs = [
