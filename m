From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faudio: 26.12 -> 27.01
Date: Fri, 01 Jan 2027 20:37:34 +0000
Message-ID: <610276.patch.6b52e56ec0bb@nixpkgs.nixlore.dev>
In-Reply-To: <610276@nixpkgs.nixlore.dev>
References: <610276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610276/commits/6b52e56ec0bb01531962bff94aba6a37370c94f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faudio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faudio/package.nix b/pkgs/by-name/fa/faudio/package.nix
index ef2dad4bda5b..bcdd7a11dc02 100644
--- a/pkgs/by-name/fa/faudio/package.nix
+++ b/pkgs/by-name/fa/faudio/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "faudio";
-  version = "26.12";
+  version = "27.01";
 
   src = fetchFromGitHub {
     owner = "FNA-XNA";
     repo = "FAudio";
     tag = finalAttrs.version;
-    hash = "sha256-7BqKaTu9q/jQx6yCAbTbmu3L6ySoTt7vBjPAfutOBFU=";
+    hash = "sha256-4Q/aGcX9Rw6zh4/i2eRl1ZJUWPR/My/ZqAbHwsg/Fk8=";
   };
 
   nativeBuildInputs = [ cmake ];
