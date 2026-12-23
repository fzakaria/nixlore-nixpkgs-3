From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xenia-canary: 0-unstable-2026-12-06 -> 0-unstable-2026-12-23
Date: Wed, 23 Dec 2026 23:26:02 +0000
Message-ID: <606697.patch.18fb5b76f875@nixpkgs.nixlore.dev>
In-Reply-To: <606697@nixpkgs.nixlore.dev>
References: <606697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606697/commits/18fb5b76f875168c610bb2f6e4840d4ac5a74b44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenia-canary/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index 3d0e78ea878c..53e325ffd5b6 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -33,14 +33,14 @@ let
 in
 llvmPackages_20.stdenv.mkDerivation {
   pname = "xenia-canary";
-  version = "0-unstable-2026-12-06";
+  version = "0-unstable-2026-12-23";
 
   src = fetchFromGitHub {
     owner = "xenia-canary";
     repo = "xenia-canary";
     fetchSubmodules = true;
-    rev = "47c5fe5dc793e91ad6dc0f319a50705bae994b6b";
-    hash = "sha256-fEp1ukJljVQwpzUcsr/soZfFgW4ANbCOeaXfoe4hpIs=";
+    rev = "96f18284bd913999dd51bd12db318ec7463eb1f1";
+    hash = "sha256-Obn2bjLeJJY47pc/ItxrnlhdLG5RgY5FcPFnQGbmy4E=";
   };
 
   dontConfigure = true;
