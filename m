From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polkadot: 2611 -> 2612
Date: Wed, 23 Dec 2026 18:01:54 +0000
Message-ID: <606565.patch.db323acc0fe2@nixpkgs.nixlore.dev>
In-Reply-To: <606565@nixpkgs.nixlore.dev>
References: <606565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606565/commits/db323acc0fe2740ffbe7c06fe6ef5c87be3951a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polkadot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polkadot/package.nix b/pkgs/by-name/po/polkadot/package.nix
index a1bdf12a9033..6bd5b11ece65 100644
--- a/pkgs/by-name/po/polkadot/package.nix
+++ b/pkgs/by-name/po/polkadot/package.nix
@@ -16,13 +16,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "polkadot";
-  version = "2611";
+  version = "2612";
 
   src = fetchFromGitHub {
     owner = "paritytech";
     repo = "polkadot-sdk";
     rev = "polkadot-stable${finalAttrs.version}";
-    hash = "sha256-CFumZMY9XJ3HD6tRb5jfCcvRmmP2Hm0BWPNgBo0I4uw=";
+    hash = "sha256-+WrV1mPtSVFjkB5KY+3aQHOEVgWB5HlOylqvQqmJRy8=";
 
     # the build process of polkadot requires a .git folder in order to determine
     # the git commit hash that is being built and add it to the version string.
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm .git_commit
   '';
 
-  cargoHash = "sha256-8tzcCbo0J8vE+5+ZJ/peuqiqXBK+puhVvncWksNg50M=";
+  cargoHash = "sha256-9qk9Jy+MTQIXzposjT89kaDVW/dMiCkblGQ9O8klIaY=";
 
   buildType = "production";
   buildAndTestSubdir = "polkadot";
