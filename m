From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncstorage-rs: 0.25.2 -> 0.26.0
Date: Mon, 28 Dec 2026 14:06:04 +0000
Message-ID: <608503.patch.e1ecd6f2f3b4@nixpkgs.nixlore.dev>
In-Reply-To: <608503@nixpkgs.nixlore.dev>
References: <608503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608503/commits/e1ecd6f2f3b4a7e854e7de504551fd47164b2dfa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncstorage-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
index 213572b6f2c9..29390ebb6b5a 100644
--- a/pkgs/by-name/sy/syncstorage-rs/package.nix
+++ b/pkgs/by-name/sy/syncstorage-rs/package.nix
@@ -34,7 +34,7 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "syncstorage-rs";
-  version = "0.25.2";
+  version = "0.26.0";
 
   __structuredAttrs = true;
 
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mozilla-services";
     repo = "syncstorage-rs";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-qTE1e74yVDSaeROy06zhkM72mNnBe9p8jlxMb+VT4Ac=";
+    hash = "sha256-A/9ALOHvNg1bacyOwRMp87PMvwaL+990WS1mr0ZJ9GE=";
   };
 
   nativeBuildInputs = [
@@ -84,7 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ pyFxADeps ]}
   '';
 
-  cargoHash = "sha256-NuADTFpnM/OFuC7o83YX6QEWt8Daa2NLhB+arD7G+4Q=";
+  cargoHash = "sha256-mQQ+zz/xsCFSMRP12FK+opZPjw2yT3ebYv66O/Fn0g0=";
 
   # almost all tests need a DB to test against
   doCheck = false;
