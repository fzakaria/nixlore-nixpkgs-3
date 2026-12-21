From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meson: 1.12.1 -> 1.13.0
Date: Mon, 21 Dec 2026 13:13:23 +0000
Message-ID: <605526.patch.dfa923435b12@nixpkgs.nixlore.dev>
In-Reply-To: <605526@nixpkgs.nixlore.dev>
References: <605526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605526/commits/dfa923435b12fb3a46adf482e3ee8cf7a88149e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meson/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index c80fd6c6b5f9..de2fb51cae14 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -17,14 +17,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "meson";
-  version = "1.12.1";
+  version = "1.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mesonbuild";
     repo = "meson";
     tag = finalAttrs.version;
-    hash = "sha256-cQphgkEWNpjjs7DuV5+6KGDhsmQ4x09cH+FU0lfoB0Y=";
+    hash = "sha256-1kb+6CBgjhqARSmpyL+nNXA0yYG7y7NoEIm3qTCSIN0=";
   };
 
   patches = [
