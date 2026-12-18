From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mt-st: 1.9 -> 1.10
Date: Fri, 18 Dec 2026 22:36:22 +0000
Message-ID: <604434.patch.880e108c014b@nixpkgs.nixlore.dev>
In-Reply-To: <604434@nixpkgs.nixlore.dev>
References: <604434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604434/commits/880e108c014ba141baa1af44fe5cb5378199ba08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mt-st/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mt/mt-st/package.nix b/pkgs/by-name/mt/mt-st/package.nix
index b10cf26c995a..bb640f8727eb 100644
--- a/pkgs/by-name/mt/mt-st/package.nix
+++ b/pkgs/by-name/mt/mt-st/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mt-st";
-  version = "1.9";
+  version = "1.10";
 
   src = fetchFromGitHub {
     owner = "iustin";
     repo = "mt-st";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AptSSnCKpQOF7kRkGbKyHgwMDVn3c4kgNBOF2g++06Y=";
+    hash = "sha256-VPZd7fFoewJVoVPUSKfxNi6UbB45NpE2N++ww1i1OOU=";
   };
 
   installFlags = [
