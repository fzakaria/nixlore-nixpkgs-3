From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vrpn: 07.36 -> 07.40
Date: Mon, 14 Dec 2026 11:19:53 +0000
Message-ID: <602285.patch.2ece2693851c@nixpkgs.nixlore.dev>
In-Reply-To: <602285@nixpkgs.nixlore.dev>
References: <602285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602285/commits/2ece2693851c8ba31be4bbeff6af4f9a5f375079
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vr/vrpn/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vr/vrpn/package.nix b/pkgs/by-name/vr/vrpn/package.nix
index 87c1837bec5e..79b9cc8fcbe6 100644
--- a/pkgs/by-name/vr/vrpn/package.nix
+++ b/pkgs/by-name/vr/vrpn/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vrpn";
-  version = "07.36";
+  version = "07.40";
 
   src = fetchFromGitHub {
     owner = "vrpn";
     repo = "vrpn";
     rev = "version_${finalAttrs.version}";
-    hash = "sha256-eXmj9Wqm+ytsnypC+MrOLnJg9zlri5y0puavamZqFmY=";
+    hash = "sha256-9b/cadxgpRInFk7coXjaXlSmVZaviwwuaWT5cAKCdgI=";
   };
 
   nativeBuildInputs = [
