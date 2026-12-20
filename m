From: "Gabriel Matozo" <gabrielmatozo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] gronx: 0.4.3 -> 0.4.4
Date: Sun, 20 Dec 2026 13:43:56 +0000
Message-ID: <605067.patch.1a93379f0e86@nixpkgs.nixlore.dev>
In-Reply-To: <605067@nixpkgs.nixlore.dev>
References: <605067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605067/commits/1a93379f0e8629e4d409c2c4f12723fddce9d379
X-GitHub-Login: GabrielMatozo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220134356.QSkDGQQK5Yuo5GMLr8lpxSEWrsEjjzSuVd4OIc9db-o@z>

---
 pkgs/by-name/gr/gronx/Cargo.lock  | 2 +-
 pkgs/by-name/gr/gronx/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gronx/Cargo.lock b/pkgs/by-name/gr/gronx/Cargo.lock
index 6d5ae65d0269..c3754f30009c 100644
--- a/pkgs/by-name/gr/gronx/Cargo.lock
+++ b/pkgs/by-name/gr/gronx/Cargo.lock
@@ -199,7 +199,7 @@ dependencies = [
 
 [[package]]
 name = "gronx"
-version = "0.4.3"
+version = "0.4.4"
 dependencies = [
  "clap",
  "clap_complete",
diff --git a/pkgs/by-name/gr/gronx/package.nix b/pkgs/by-name/gr/gronx/package.nix
index dcc03d4553c4..34ca12295a39 100644
--- a/pkgs/by-name/gr/gronx/package.nix
+++ b/pkgs/by-name/gr/gronx/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gronx";
-  version = "0.4.3";
+  version = "0.4.4";
 
   __structuredAttrs = true;
 
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "GabrielMatozo";
     repo = "gronx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+JqVe4fOqd4SPIDUYIj8hRP3p5nfFs3odG1z3uxKt0c=";
+    hash = "sha256-qkXzzd2Bz6bz45BAzJzsqbf5OIaWAHy83excWoojS98=";
   };
 
   cargoLock.lockFile = ./Cargo.lock;
