From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alglib: 4.08.0 -> 4.09.0
Date: Sat, 02 Jan 2027 01:16:26 +0000
Message-ID: <610390.patch.0a45c726fddf@nixpkgs.nixlore.dev>
In-Reply-To: <610390@nixpkgs.nixlore.dev>
References: <610390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610390/commits/0a45c726fddf4c0e5c1e8e487212e0357ca7a4e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alglib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alglib/package.nix b/pkgs/by-name/al/alglib/package.nix
index d545e8f148a5..a5f20b7c42e3 100644
--- a/pkgs/by-name/al/alglib/package.nix
+++ b/pkgs/by-name/al/alglib/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "alglib3";
-  version = "4.08.0";
+  version = "4.09.0";
 
   src = fetchurl {
     url = "https://www.alglib.net/translator/re/alglib-${finalAttrs.version}.cpp.gpl.tgz";
-    sha256 = "sha256-mKPtCE+wLFagvBVDida8oQCyO7N0klWkyHFjkip3aoY=";
+    sha256 = "sha256-ucxXedt72jm0aoEm/EZNrQ3K9nN2TAF1JsT0o6hC4eo=";
   };
 
   nativeBuildInputs = [
