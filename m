From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: 0-unstable-2026-08-03 -> 0-unstable-2026-12-18
Date: Wed, 12 Aug 2026 16:53:56 +0000
Message-ID: <551946.patch.7a70a4a79321@nixpkgs.nixlore.dev>
In-Reply-To: <551946@nixpkgs.nixlore.dev>
References: <551946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551946/commits/7a70a4a7932144799fa805331b8558e8cb37185a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crosvm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
index d8f511a923a8..d83474065fd6 100644
--- a/pkgs/by-name/cr/crosvm/package.nix
+++ b/pkgs/by-name/cr/crosvm/package.nix
@@ -21,18 +21,18 @@
 
 rustPlatform.buildRustPackage {
   pname = "crosvm";
-  version = "0-unstable-2026-08-03";
+  version = "0-unstable-2026-12-18";
 
   src = fetchgit {
     url = "https://chromium.googlesource.com/chromiumos/platform/crosvm";
-    rev = "b4a952843aea56f36b1cdccea3cc3b92edc078b8";
-    hash = "sha256-yQZ+Sf/pRScIGERyA8J4V9ukCwD0bjbi2QIhIzUHQwA=";
+    rev = "c3078afcdee84145688de0416cc82095d10b0765";
+    hash = "sha256-qujSX0IibiZ/4Lp4XHTMgJo/6/RwFki11pGbq0kenoI=";
     fetchSubmodules = true;
   };
 
   separateDebugInfo = true;
 
-  cargoHash = "sha256-wZm3bjXQJXHOgRVq5+AxMA0DJpEp96xvgwxzKBeI9HU=";
+  cargoHash = "sha256-AJMSmYt6RSSdsqSaWrr5NxBdcY34q8MhhEJnCe0k9FM=";
 
   nativeBuildInputs = [
     pkg-config
