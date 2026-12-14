From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] merve: 1.2.2 -> 1.2.3
Date: Mon, 14 Dec 2026 20:13:39 +0000
Message-ID: <602461.patch.dfad5e2a576f@nixpkgs.nixlore.dev>
In-Reply-To: <602461@nixpkgs.nixlore.dev>
References: <602461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602461/commits/dfad5e2a576faa66095df8cc24741c97c74e4e85
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3a311fceeed377f7314362b105106ad5178e8b4)
---
 pkgs/by-name/me/merve/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/merve/package.nix b/pkgs/by-name/me/merve/package.nix
index 066ac8fd351d..099d23a715f4 100644
--- a/pkgs/by-name/me/merve/package.nix
+++ b/pkgs/by-name/me/merve/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "merve";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "merve";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CrdQNAAUbV9k15IFEQjYiMpwbj3iE7imjnN6HloTk40=";
+    hash = "sha256-M8GDrUp4kPepX9VR8VdMmJusKKQl7sGx2L64IFtv5nM=";
   };
 
   doCheck = true;
