From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] scalable-cli: 1.3.0 -> 1.4.0
Date: Sat, 21 Nov 2026 12:32:38 +0000
Message-ID: <591265.patch.b890da31bcda@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/b890da31bcda8e4758233bc8de836a1f715d3719
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalable-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sc/scalable-cli/package.nix b/pkgs/by-name/sc/scalable-cli/package.nix
index 5b719376c25e..701a1208cdc7 100644
--- a/pkgs/by-name/sc/scalable-cli/package.nix
+++ b/pkgs/by-name/sc/scalable-cli/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "scalable-cli";
-  version = "1.3.0";
+  version = "1.4.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ScalableCapital";
     repo = "scalable-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hK+4cBnwFsP3rjVnkR1+SQtCf1hE8a+QeowWKX1m7E4=";
+    hash = "sha256-LE2v1rsOSuODrWZsCWeiCj8FcjWE33ZAMxKkOUO5Nxs=";
   };
 
-  cargoHash = "sha256-QZKy/W75y6yeBRg0CkYEfx0aawK0xirICiucE1SBt8Y=";
+  cargoHash = "sha256-ZGwvaKC6L3QuCWY3xrkdJ0q51ZjHJvfTrnVXc72RcjI=";
 
   buildFeatures = [ "channel-prod" ];
 
