From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kissat: 4.0.4 -> 4.0.5
Date: Tue, 15 Dec 2026 13:01:35 +0000
Message-ID: <602764.patch.4b6296e8d733@nixpkgs.nixlore.dev>
In-Reply-To: <602764@nixpkgs.nixlore.dev>
References: <602764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602764/commits/4b6296e8d733755b1a7d03fabe80cf9ad58b7d29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215130135.tOkizcXdMaPwmSKov2pPwO_PFEYgD5tm4DQqL_ogqlI@z>

---
 pkgs/by-name/ki/kissat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kissat/package.nix b/pkgs/by-name/ki/kissat/package.nix
index 0fb85747b31e..5271c41083c9 100644
--- a/pkgs/by-name/ki/kissat/package.nix
+++ b/pkgs/by-name/ki/kissat/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "kissat";
-  version = "4.0.4";
+  version = "4.0.5";
 
   src = fetchFromGitHub {
     owner = "arminbiere";
     repo = "kissat";
     rev = "rel-${finalAttrs.version}";
-    sha256 = "sha256-hgB1U2Pmh1hEyNA3ej3fXxxf0YjCRgtOuSddRl6s0eo=";
+    sha256 = "sha256-Jpn6hMoyoHXCrDBpK9kePKWktdv/+b6G2TKuy803Txk=";
   };
 
   outputs = [
