From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mpd-discord-rpc: 1.11.0 -> 1.12.0
Date: Wed, 16 Dec 2026 13:39:34 +0000
Message-ID: <603204.patch.974267c43fa1@nixpkgs.nixlore.dev>
In-Reply-To: <603204@nixpkgs.nixlore.dev>
References: <603204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603204/commits/974267c43fa1c2cf62fcdb8e06dde8a8667dd5ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f98cee30eabebf9614aa0ca2a9dd28b1245c2a43)
---
 pkgs/by-name/mp/mpd-discord-rpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpd-discord-rpc/package.nix b/pkgs/by-name/mp/mpd-discord-rpc/package.nix
index 2e58bcec3f2c..7336f941d7da 100644
--- a/pkgs/by-name/mp/mpd-discord-rpc/package.nix
+++ b/pkgs/by-name/mp/mpd-discord-rpc/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mpd-discord-rpc";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "JakeStanger";
     repo = "mpd-discord-rpc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vP6d5HxlfLSIobWm7h34ttHjzpx+UZKE6Iyj9QfTRl0=";
+    hash = "sha256-/F5r+v7t2eKjWjjLjywJjD9ZquQgmtpRjBJ8EhHpg0s=";
   };
 
-  cargoHash = "sha256-Pw/Y3STSzOtgWYu1OnmdV2Ybxl1WuIwqfGKbmRruR7w=";
+  cargoHash = "sha256-Qq0G8EXwplimv7ofO62/Yu62JoV6NAqCXR7YQIS3Xw8=";
 
   nativeBuildInputs = [
     pkg-config
