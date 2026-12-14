From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcotp: 4.2.2 -> 4.3.0
Date: Mon, 14 Dec 2026 12:48:01 +0000
Message-ID: <602311.patch.125085a36457@nixpkgs.nixlore.dev>
In-Reply-To: <602311@nixpkgs.nixlore.dev>
References: <602311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602311/commits/125085a3645717938bf90a4aed3a5501d8da6f43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcotp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcotp/package.nix b/pkgs/by-name/li/libcotp/package.nix
index 3f65cd8ff155..066f0e5982e3 100644
--- a/pkgs/by-name/li/libcotp/package.nix
+++ b/pkgs/by-name/li/libcotp/package.nix
@@ -8,7 +8,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcotp";
-  version = "4.2.2";
+  version = "4.3.0";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "paolostivanin";
     repo = "libcotp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qHHrINqH+bq7af/5lUwnj/VYkwunr+4WCBocwq60hPM=";
+    hash = "sha256-wmb50FmX8OVAzjpOl3AiH+9ZMXiITJB3XgZ/g/z2a9Q=";
   };
 
   buildInputs = [ libgcrypt ];
