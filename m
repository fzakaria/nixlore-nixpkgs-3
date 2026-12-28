From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnghttp2: 1.71.0 -> 1.72.0
Date: Mon, 28 Dec 2026 20:53:11 +0000
Message-ID: <608660.patch.cd0ae9a11228@nixpkgs.nixlore.dev>
In-Reply-To: <608660@nixpkgs.nixlore.dev>
References: <608660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608660/commits/cd0ae9a1122889812c3718780c75f4d726da08bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/nghttp2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/nghttp2/package.nix b/pkgs/by-name/ng/nghttp2/package.nix
index 6d748cc4dfa5..2b0f081248e4 100644
--- a/pkgs/by-name/ng/nghttp2/package.nix
+++ b/pkgs/by-name/ng/nghttp2/package.nix
@@ -44,11 +44,11 @@ assert enableJemalloc -> enableApp;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nghttp2";
-  version = "1.71.0";
+  version = "1.72.0";
 
   src = fetchurl {
     url = "https://github.com/nghttp2/nghttp2/releases/download/v${finalAttrs.version}/nghttp2-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-IlVe1/HKgLfNdmWe0tuqBBJC0dv7LBX4jv5Nk66VNTc=";
+    hash = "sha256-uTzOeP2t4sy03k3TpsUDQthbvgJMFDNQ45Yd4s/NOHg=";
   };
 
   outputs = [
