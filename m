From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwsm: 0.27.3 -> 0.28.0
Date: Thu, 24 Dec 2026 09:30:32 +0000
Message-ID: <606828.patch.8af26375c8e6@nixpkgs.nixlore.dev>
In-Reply-To: <606828@nixpkgs.nixlore.dev>
References: <606828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606828/commits/8af26375c8e673aa61c7118d74b798dd342ca84a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uw/uwsm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uw/uwsm/package.nix b/pkgs/by-name/uw/uwsm/package.nix
index b3f4ae1aa35d..f445fcac7b59 100644
--- a/pkgs/by-name/uw/uwsm/package.nix
+++ b/pkgs/by-name/uw/uwsm/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "uwsm";
-  version = "0.27.3";
+  version = "0.28.0";
 
   src = fetchFromGitHub {
     owner = "Vladimir-csp";
     repo = "uwsm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nYw6Y+kOsCqayV6zgj+wnyQmckieRlRkvcDv447kGWY=";
+    hash = "sha256-k0uMFL/jY/FDlpxqAS/u70BpOUqhdHrVtIFkeROnke8=";
   };
 
   nativeBuildInputs = [
