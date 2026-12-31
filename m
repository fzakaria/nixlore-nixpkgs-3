From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scalable-cli: 1.4.0 -> 1.5.1
Date: Thu, 31 Dec 2026 16:18:19 +0000
Message-ID: <609889.patch.5cdde2ec9e0a@nixpkgs.nixlore.dev>
In-Reply-To: <609889@nixpkgs.nixlore.dev>
References: <609889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609889/commits/5cdde2ec9e0a77191334a20d7c3ee63cc9296c27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalable-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scalable-cli/package.nix b/pkgs/by-name/sc/scalable-cli/package.nix
index 701a1208cdc7..ed33183ea392 100644
--- a/pkgs/by-name/sc/scalable-cli/package.nix
+++ b/pkgs/by-name/sc/scalable-cli/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scalable-cli";
-  version = "1.4.0";
+  version = "1.5.1";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ScalableCapital";
     repo = "scalable-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LE2v1rsOSuODrWZsCWeiCj8FcjWE33ZAMxKkOUO5Nxs=";
+    hash = "sha256-V+g3RLgZnFf6m8b9h1Mjo2UW+Rl70aErqYgCMF99Zrc=";
   };
 
-  cargoHash = "sha256-ZGwvaKC6L3QuCWY3xrkdJ0q51ZjHJvfTrnVXc72RcjI=";
+  cargoHash = "sha256-pQ88cAqM6k3aRCPYyRfz1r/k7nQYQ+xpWCZQDGzTSlo=";
 
   buildFeatures = [ "channel-prod" ];
 
