From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-server: 1.0.0-beta.3 -> 2.0.0-rc.3
Date: Sun, 20 Dec 2026 03:29:41 +0000
Message-ID: <604923.patch.7e1a63fa8476@nixpkgs.nixlore.dev>
In-Reply-To: <604923@nixpkgs.nixlore.dev>
References: <604923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604923/commits/7e1a63fa84765553a8211b5439c809501755644e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220032941.Sj93TFcdcwa4XSDZE19CX0W-rLVhh68cmodUlAW1NmY@z>

---
 pkgs/by-name/js/json-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/json-server/package.nix b/pkgs/by-name/js/json-server/package.nix
index 69db46ae0571..94fb8493f79b 100644
--- a/pkgs/by-name/js/json-server/package.nix
+++ b/pkgs/by-name/js/json-server/package.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "json-server";
-  version = "1.0.0-beta.3";
+  version = "2.0.0-rc.3";
 
   src = fetchFromGitHub {
     owner = "typicode";
     repo = "json-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NDSmlW5SiA81Tf6kfkaaKUh05aGZEBajqkLZoxBv0Wc=";
+    hash = "sha256-+rD9WPxq4aNGAgOhy8yxvRi2fvqVoLX730+vN4sSgd0=";
   };
 
-  npmDepsHash = "sha256-HZmCxMKgxJ+ZiRDXh/iVmytNMbPoYzSuI0F8YmkcfZI=";
+  npmDepsHash = "sha256-jckA217llyi+G51h3uNlx1/eHF3zoNRizTL3iuU3jOY=";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=unstable" ]; };
 
