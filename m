From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dbeaver-bin: 26.3.0 -> 26.3.1
Date: Tue, 29 Dec 2026 11:21:58 +0000
Message-ID: <608885.patch.ffea1f10721d@nixpkgs.nixlore.dev>
In-Reply-To: <608885@nixpkgs.nixlore.dev>
References: <608885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608885/commits/ffea1f10721d6e179956144213833a5ece51c681
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/db/dbeaver-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/db/dbeaver-bin/package.nix b/pkgs/by-name/db/dbeaver-bin/package.nix
index 2abeaf06b5c5..61e827a3d8f3 100644
--- a/pkgs/by-name/db/dbeaver-bin/package.nix
+++ b/pkgs/by-name/db/dbeaver-bin/package.nix
@@ -19,7 +19,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "dbeaver-bin";
-  version = "26.3.0";
+  version = "26.3.1";
 
   src =
     let
@@ -31,9 +31,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         aarch64-darwin = "macos-aarch64.dmg";
       };
       hash = selectSystem {
-        x86_64-linux = "sha256-PQZTpK+/D/x+eSfqeT8aWa+yRcSHArXbdXuD/ZY6AtU=";
-        aarch64-linux = "sha256-IUHJB/fUP0AjcO96wH/qjojH0F+OUzyz5QipDZVsCD8=";
-        aarch64-darwin = "sha256-A54Xq5YoMhHIpknaRhIDbzBf5Rl4yE5Pe/FxzJXsfto=";
+        x86_64-linux = "sha256-Peak0muEeAlwG6LHi/+yaRcWtK5z6LWdmtQBRi5GWJk=";
+        aarch64-linux = "sha256-JFY0IT1ieNSs0vOaRrcTqCFx1COTy7w1vJpuvFL2Eso=";
+        aarch64-darwin = "sha256-4FqMVHiTkZl27fOw2xZ9fZd777+a+aNSzbJLpHIeVVI=";
       };
     in
     fetchurl {
