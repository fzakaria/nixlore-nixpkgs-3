From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] daqp: 0.9.1 -> 0.12.1
Date: Wed, 16 Dec 2026 19:04:58 +0000
Message-ID: <603349.patch.23598f91b611@nixpkgs.nixlore.dev>
In-Reply-To: <603349@nixpkgs.nixlore.dev>
References: <603349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603349/commits/23598f91b611a0037a7973ed47f1f9d823a53dbd
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216190458.18jmzF1fKsZ_LilvbZddU6quyFxNL67UhpGxn4PFcLk@z>

---
 pkgs/by-name/da/daqp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daqp/package.nix b/pkgs/by-name/da/daqp/package.nix
index 607d0ff217ea..f18725b4dcef 100644
--- a/pkgs/by-name/da/daqp/package.nix
+++ b/pkgs/by-name/da/daqp/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "daqp";
-  version = "0.9.1";
+  version = "0.12.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "darnstrom";
     repo = "daqp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ms+N/m33zqO0qgtQykOI++eCkDPf50qf8lbi+tO5ae0=";
+    hash = "sha256-a76FkkHW9XpVjRBmHVGiuVRRUUUCoXl3e29dScAR+7I=";
   };
 
   nativeBuildInputs = [
