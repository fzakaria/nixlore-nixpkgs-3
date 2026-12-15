From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-rss-feed-full: 3.0.0 -> 3.0.1
Date: Tue, 15 Dec 2026 16:55:42 +0000
Message-ID: <602855.patch.88641ac7200a@nixpkgs.nixlore.dev>
In-Reply-To: <602855@nixpkgs.nixlore.dev>
References: <602855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602855/commits/88641ac7200a93a61696b3c8e4693b486fe34a51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215165542.i00R-U2BoBPkx271dxUv7Xp-fJdB64XbAHBgZGPDVmg@z>

---
 pkgs/by-name/md/mdbook-rss-feed/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-rss-feed/package.nix b/pkgs/by-name/md/mdbook-rss-feed/package.nix
index 6c9bb9f1ef4a..633c123f6898 100644
--- a/pkgs/by-name/md/mdbook-rss-feed/package.nix
+++ b/pkgs/by-name/md/mdbook-rss-feed/package.nix
@@ -14,17 +14,17 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdbook-rss-feed";
-  version = "3.0.0";
+  version = "3.0.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "saylesss88";
     repo = "mdbook-rss-feed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fE7yd53pmaloOEcpCGnsHhBfosAnvU6GcMs94DY1rRo=";
+    hash = "sha256-6191+j+TNM57drzFVs/fI0oqvpMmXuSyyNszxPXZJv8=";
   };
 
-  cargoHash = "sha256-n+E8vrOiz3p7r7X1aJBOHKD0ZxQwWiAhSZIuzg5b9GE=";
+  cargoHash = "sha256-obVfp+GQQKbK9k6XABOXLzvJCe9pAxumM6FYZY+jb5I=";
 
   inherit buildFeatures;
 
