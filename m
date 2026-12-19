From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubetail: 1.6.22 -> 2.0.0
Date: Sat, 19 Dec 2026 14:02:36 +0000
Message-ID: <604667.patch.ab7f11d0331f@nixpkgs.nixlore.dev>
In-Reply-To: <604667@nixpkgs.nixlore.dev>
References: <604667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604667/commits/ab7f11d0331ff10394ff10aafeb0389b1192d3eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubetail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ku/kubetail/package.nix b/pkgs/by-name/ku/kubetail/package.nix
index 3eb214e0b81b..bf73f0f6485d 100644
--- a/pkgs/by-name/ku/kubetail/package.nix
+++ b/pkgs/by-name/ku/kubetail/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kubetail";
-  version = "1.6.22";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "johanhaleby";
     repo = "kubetail";
     rev = finalAttrs.version;
-    sha256 = "sha256-iCZoK9is3Zpew0q61ZpG/OK3RLU4Fb6XCh7eVaVrTEY=";
+    sha256 = "sha256-CVfblEee+GBi/F/EfXrL6fnAGK9YqoCriXZCDy4TyG0=";
   };
 
   nativeBuildInputs = [
