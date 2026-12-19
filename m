From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siril: 1.4.5 -> 1.4.6
Date: Sat, 19 Dec 2026 13:52:22 +0000
Message-ID: <604662.patch.dac856626a1a@nixpkgs.nixlore.dev>
In-Reply-To: <604662@nixpkgs.nixlore.dev>
References: <604662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604662/commits/dac856626a1a08f007028a5ad981e51a8728c240
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siril/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/siril/package.nix b/pkgs/by-name/si/siril/package.nix
index 3aad18706b61..32db93c98709 100644
--- a/pkgs/by-name/si/siril/package.nix
+++ b/pkgs/by-name/si/siril/package.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "siril";
-  version = "1.4.5";
+  version = "1.4.6";
 
   src = fetchFromGitLab {
     owner = "free-astro";
     repo = "siril";
     tag = finalAttrs.version;
-    hash = "sha256-tPk1Dm545J2aAlAFwGtxLcAq0MsxJGCRBY2VaEh/1js=";
+    hash = "sha256-LzApdTZTCGdsrWyiev9P1mR3fWN5D0jLI0jOeIX/fp4=";
   };
 
   nativeBuildInputs = [
