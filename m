From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] utm: 5.0.8 -> 5.0.9-2
Date: Mon, 14 Dec 2026 15:03:13 +0000
Message-ID: <602352.patch.d3d04b0a7065@nixpkgs.nixlore.dev>
In-Reply-To: <602352@nixpkgs.nixlore.dev>
References: <602352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602352/commits/d3d04b0a706533dad85e0d74ba39fa57c7947607
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ut/utm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ut/utm/package.nix b/pkgs/by-name/ut/utm/package.nix
index d949f51fbf16..1b84f649a895 100644
--- a/pkgs/by-name/ut/utm/package.nix
+++ b/pkgs/by-name/ut/utm/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "utm";
-  version = "5.0.8";
+  version = "5.0.9-2";
 
   src = fetchurl {
     url = "https://github.com/utmapp/UTM/releases/download/v${finalAttrs.version}/UTM.dmg";
-    hash = "sha256-ey17LioCs94XV+8ZqPNlc+bZzOroyMygq8vKpKhSAZo=";
+    hash = "sha256-Gnbdz2GrQkpa4dG2ihapsuhLdIcWr86QXud3QNjoYSc=";
   };
 
   nativeBuildInputs = [
