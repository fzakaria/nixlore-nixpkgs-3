From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umoupen: 0.9.66 -> 0.9.67
Date: Thu, 31 Dec 2026 21:16:04 +0000
Message-ID: <609959.patch.047ed7d312d2@nixpkgs.nixlore.dev>
In-Reply-To: <609959@nixpkgs.nixlore.dev>
References: <609959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609959/commits/047ed7d312d21bd01a76b2022f8f6d43cf505b7d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umoupen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/um/umoupen/package.nix b/pkgs/by-name/um/umoupen/package.nix
index a406dd13b977..01f176724004 100644
--- a/pkgs/by-name/um/umoupen/package.nix
+++ b/pkgs/by-name/um/umoupen/package.nix
@@ -11,7 +11,7 @@
 let
   pname = "umoupen";
   appname = "Umoupen";
-  version = "0.9.66";
+  version = "0.9.67";
 
   inherit (stdenvNoCC.hostPlatform) system;
 
@@ -19,11 +19,11 @@ let
     {
       x86_64-linux = fetchurl {
         url = "https://github.com/umousoft/umoupen-releases/releases/download/v${version}/Umoupen-x86_64.AppImage";
-        hash = "sha256-vD3RLhIuY/NtgHgDH8TrXx+2WmxOqeFgoZu0dkMAFUY=";
+        hash = "sha256-CzSJZbyz0jnDUYbel2nc2JIB6Plbh+a8KM0+mnAGAJ4=";
       };
       aarch64-darwin = fetchurl {
         url = "https://github.com/umousoft/umoupen-releases/releases/download/v${version}/Umoupen-mac-arm.zip";
-        hash = "sha256-7TrXI8LJGD/wGa7fNl3Lb0yMwsfXW2oRQfd9C8dCgtE=";
+        hash = "sha256-Rnhz7aMn9ONwQjvTLpdfin3SlpGT198KisVtvbogJqQ=";
       };
     }
     .${system} or (throw "umoupen: ${system} is unsupported.");
