From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gearboy: 3.8.23 -> 3.8.24
Date: Sat, 19 Dec 2026 10:30:53 +0000
Message-ID: <604598.patch.c3a32af3592e@nixpkgs.nixlore.dev>
In-Reply-To: <604598@nixpkgs.nixlore.dev>
References: <604598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604598/commits/c3a32af3592e6f51d52cc4e1358d1cb90f0c0a55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gearboy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gearboy/package.nix b/pkgs/by-name/ge/gearboy/package.nix
index f4d6db8f6529..c30f0fe2b12e 100644
--- a/pkgs/by-name/ge/gearboy/package.nix
+++ b/pkgs/by-name/ge/gearboy/package.nix
@@ -16,13 +16,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gearboy";
-  version = "3.8.23";
+  version = "3.8.24";
 
   src = fetchFromGitHub {
     owner = "drhelius";
     repo = "Gearboy";
     tag = finalAttrs.version;
-    hash = "sha256-G4UCV6BTx3vgFeFgb6q9MM3hJSqlIn412NFWEUxPD48=";
+    hash = "sha256-885qrcciAVn8Xnr+A/yqX7SJhuh6RALzpOruVU28znw=";
   };
 
   __structuredAttrs = true;
