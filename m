From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cimg: 4.0.8 -> 4.1.1
Date: Fri, 04 Dec 2026 07:06:30 +0000
Message-ID: <597372.patch.effe3d2c444d@nixpkgs.nixlore.dev>
In-Reply-To: <597372@nixpkgs.nixlore.dev>
References: <597372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597372/commits/effe3d2c444dfdebecfe972d30560cdd163ebc2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cimg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cimg/package.nix b/pkgs/by-name/ci/cimg/package.nix
index 74449e06d34e..13c727847866 100644
--- a/pkgs/by-name/ci/cimg/package.nix
+++ b/pkgs/by-name/ci/cimg/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cimg";
-  version = "4.0.8";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "GreycLab";
     repo = "CImg";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-FzogMwBI/CEgC/94ca3pkvWoJmP4u/Sslytw9xykmD8=";
+    hash = "sha256-tHjE4e7qUv1kbwzBHCbB4dh7UIzcGQhUS5rFQbbmxEE=";
   };
 
   outputs = [
