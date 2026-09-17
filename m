From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mstflint: 4.37.0-1 -> 4.38.1-1
Date: Thu, 17 Sep 2026 19:26:38 +0000
Message-ID: <564317.patch.2e5124282ad8@nixpkgs.nixlore.dev>
In-Reply-To: <564317@nixpkgs.nixlore.dev>
References: <564317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564317/commits/2e5124282ad82bf03433182c8865338f24241dfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/mstflint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/mstflint/package.nix b/pkgs/by-name/ms/mstflint/package.nix
index 0c98e515e8f6..f0edf0fc7a27 100644
--- a/pkgs/by-name/ms/mstflint/package.nix
+++ b/pkgs/by-name/ms/mstflint/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mstflint";
-  version = "4.37.0-1";
+  version = "4.38.1-1";
 
   src = fetchFromGitHub {
     owner = "Mellanox";
     repo = finalAttrs.pname;
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E6Z/MkDdWH9jQFB/fFPsEz4kxU6DCGnO/4DU6RPu7dM=";
+    hash = "sha256-rY8ra+P2AdxKPPjPh2GS8BrVOgk4PL2oJOI7dDImXv0=";
   };
 
   nativeBuildInputs = [
