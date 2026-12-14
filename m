From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libcanberra: change to sri hash
Date: Mon, 14 Dec 2026 21:30:57 +0000
Message-ID: <602503.patch.3571de8fb1ec@nixpkgs.nixlore.dev>
In-Reply-To: <602503@nixpkgs.nixlore.dev>
References: <602503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602503/commits/3571de8fb1ec21dbffad9c90f60b5ecada34fd64
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcanberra/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
index 7c8f51c0aaad..be61ce195ae8 100644
--- a/pkgs/by-name/li/libcanberra/package.nix
+++ b/pkgs/by-name/li/libcanberra/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "http://0pointer.de/lennart/projects/libcanberra/libcanberra-${finalAttrs.version}.tar.xz";
-    sha256 = "0wps39h8rx2b00vyvkia5j40fkak3dpipp1kzilqla0cgvk73dn2";
+    hash = "sha256-wrZx5n4MKIpp/DPcG28bU00HiCwqzu03AEv0jGAa+nI=";
   };
 
   outputs = [
