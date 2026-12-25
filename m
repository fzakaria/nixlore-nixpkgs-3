From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/37] twitch-tui: 3.0.3 -> 3.0.4
Date: Fri, 25 Dec 2026 15:54:33 +0000
Message-ID: <607269.patch.5f13c2df4f8c@nixpkgs.nixlore.dev>
In-Reply-To: <607269@nixpkgs.nixlore.dev>
References: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269/commits/5f13c2df4f8cda8432058e1d9086c746757af081
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/twitch-tui/package.nix b/pkgs/by-name/tw/twitch-tui/package.nix
index 3754c7919423..c8376bf125c0 100644
--- a/pkgs/by-name/tw/twitch-tui/package.nix
+++ b/pkgs/by-name/tw/twitch-tui/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "twitch-tui";
-  version = "3.0.3";
+  version = "3.0.4";
 
   src = fetchFromGitHub {
     owner = "Xithrius";
     repo = "twitch-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+wejhvBvuBwaxnOqy6Bk9E37L894UmoHHnUBplg74AQ=";
+    hash = "sha256-BlX9vTstfJmTJBQkQUkcXb3sht5qodv9d/sCTV+KW88=";
   };
 
-  cargoHash = "sha256-xVcySDXVdXSffysVJr5e+7bm3uaeWM/rKYRQSF+eg2g=";
+  cargoHash = "sha256-fFCsTkHu2qbOIB1m9fS71/M+VcaDMPR2ie/T7oMf6uU=";
 
   nativeBuildInputs = [
     pkg-config
