From: "Gabriel Matozo" <gabrielmatozoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] gronx: 0.4.1 -> 0.4.2
Date: Sun, 20 Dec 2026 13:43:54 +0000
Message-ID: <605067.patch.dc6b44f5b7b0@nixpkgs.nixlore.dev>
In-Reply-To: <605067@nixpkgs.nixlore.dev>
References: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067/commits/dc6b44f5b7b06e61ecf78809a81d884bdfda2626
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134354.nK4VLpjDkEzgXWsFfptmzcl5s4I09mqZCMgfXO7ZUO0@z>

---
 pkgs/by-name/gr/gronx/Cargo.lock  | 3 ++-
 pkgs/by-name/gr/gronx/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gronx/Cargo.lock b/pkgs/by-name/gr/gronx/Cargo.lock
index 6d7dabe619c8..e1dee896bbc9 100644
--- a/pkgs/by-name/gr/gronx/Cargo.lock
+++ b/pkgs/by-name/gr/gronx/Cargo.lock
@@ -199,7 +199,7 @@ dependencies = [
 
 [[package]]
 name = "gronx"
-version = "0.4.1"
+version = "0.4.2"
 dependencies = [
  "clap",
  "clap_complete",
@@ -208,6 +208,7 @@ dependencies = [
  "serde_json",
  "unicode-ident",
  "ureq",
+ "url",
 ]
 
 [[package]]
diff --git a/pkgs/by-name/gr/gronx/package.nix b/pkgs/by-name/gr/gronx/package.nix
index 45e3432407fb..00cf21976509 100644
--- a/pkgs/by-name/gr/gronx/package.nix
+++ b/pkgs/by-name/gr/gronx/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gronx";
-  version = "0.4.1";
+  version = "0.4.2";
 
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "GabrielMatozo";
     repo = "gronx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/cmGjeDiYdTmPs38+P+tN4gDrFYMiFTNc/L2n73pCdc=";
+    hash = "sha256-Wm/0RV/1LBIhyQpCS3klGaScPesFXqf2uPkFjfZASOA=";
   };
 
   cargoLock.lockFile = ./Cargo.lock;
