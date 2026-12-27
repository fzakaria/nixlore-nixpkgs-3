From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuclei-templates: 10.5.4 -> 10.5.5
Date: Sun, 27 Dec 2026 09:01:38 +0000
Message-ID: <607965.patch.531be8e43e2c@nixpkgs.nixlore.dev>
In-Reply-To: <607965@nixpkgs.nixlore.dev>
References: <607965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607965/commits/531be8e43e2c9bb55644d1de7ae1e6e18078ad05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuclei-templates/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nu/nuclei-templates/package.nix b/pkgs/by-name/nu/nuclei-templates/package.nix
index 717640f2310c..081df414b2df 100644
--- a/pkgs/by-name/nu/nuclei-templates/package.nix
+++ b/pkgs/by-name/nu/nuclei-templates/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nuclei-templates";
-  version = "10.5.4";
+  version = "10.5.5";
 
   src = fetchFromGitHub {
     owner = "projectdiscovery";
     repo = "nuclei-templates";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S4+nlF+ktvajUigNff7nfzovemjowrvCbCJpt1pIQX4=";
+    hash = "sha256-71UCBcF6fifbdeIZeLAoy7/z0awpr05VI8RHG0UAIOw=";
   };
 
   installPhase = ''
