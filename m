From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _3beans: 0-unstable-2026-08-05 -> 0-unstable-2026-12-15
Date: Thu, 17 Dec 2026 04:30:26 +0000
Message-ID: <603504.patch.7bd6d14dc877@nixpkgs.nixlore.dev>
In-Reply-To: <603504@nixpkgs.nixlore.dev>
References: <603504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603504/commits/7bd6d14dc87724b85e8e68c17d581d0693eba9b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3beans/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_3/_3beans/package.nix b/pkgs/by-name/_3/_3beans/package.nix
index 86ec7fb759b7..778166552d3b 100644
--- a/pkgs/by-name/_3/_3beans/package.nix
+++ b/pkgs/by-name/_3/_3beans/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "3beans";
-  version = "0-unstable-2026-08-05";
+  version = "0-unstable-2026-12-15";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -20,8 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Hydr8gon";
     repo = "3Beans";
-    rev = "c5ce9ee29635ba229ba40a534842cf6675533bb1";
-    hash = "sha256-d+vAfNAPOqV0/9RAca25TIRjHWUYH3gM99AgAPLmpo0=";
+    rev = "43b92eb49e9df60c86220ef50f766fc1e8329206";
+    hash = "sha256-QZhQZa8KthWpkqtquP4i0Fq4xt+DedPn8mTv9vwfaAQ=";
   };
 
   nativeBuildInputs = [
