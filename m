From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf-bin: 3.14.0 -> 3.15.0
Date: Tue, 22 Dec 2026 12:33:54 +0000
Message-ID: <605969.patch.992c427a3c50@nixpkgs.nixlore.dev>
In-Reply-To: <605969@nixpkgs.nixlore.dev>
References: <605969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605969/commits/992c427a3c508a66743a3ea275274d1355971f73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/werf-bin/package.nix b/pkgs/by-name/we/werf-bin/package.nix
index 16c74795bfe0..e8041e6fb449 100644
--- a/pkgs/by-name/we/werf-bin/package.nix
+++ b/pkgs/by-name/we/werf-bin/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "werf-bin";
-  version = "3.14.0";
+  version = "3.15.0";
   __structuredAttrs = true;
 
   src =
@@ -18,15 +18,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     {
       aarch64-darwin = fetchurl {
         url = mkUrl "darwin-arm64";
-        hash = "sha256-GHcixvC+SFPGWP0IJxWz5sjFnP318gd798vUDMrMaV8=";
+        hash = "sha256-EmfwhN/FGe/JK8aRM7gWN+ipjKbtKjahD9vQSDCLWRc=";
       };
       aarch64-linux = fetchurl {
         url = mkUrl "linux-arm64";
-        hash = "sha256-J4PgW1aa9zJJkDI9vcItdXm8D3KgRJRbaUSyOO+QIMc=";
+        hash = "sha256-wNXW6VZLBLmtJHRo4UK+23ourfcYrzrylRTvD7+XI9U=";
       };
       x86_64-linux = fetchurl {
         url = mkUrl "linux-amd64";
-        hash = "sha256-jHdV+OYRw2q0ofClP8sGNxeA92UsBRIz9iqTv38Yb84=";
+        hash = "sha256-UsnLS8NZBaTgnVaYspW+HFexrw8HIwcbryHsDxEKuqU=";
       };
     }
     .${system} or (throw "Unsupported system: ${system}");
