From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbear: 2026.94 -> 2026.95
Date: Thu, 17 Dec 2026 18:08:55 +0000
Message-ID: <603869.patch.35dd379ea714@nixpkgs.nixlore.dev>
In-Reply-To: <603869@nixpkgs.nixlore.dev>
References: <603869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603869/commits/35dd379ea714f9f97a1aaef984bdbeb7131d2a54
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 018ed4ebc772429d4e7e7a2fac6b7f22707105a2)
---
 pkgs/by-name/dr/dropbear/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/dropbear/package.nix b/pkgs/by-name/dr/dropbear/package.nix
index 6d29aff6499e..b076bd90d8f9 100644
--- a/pkgs/by-name/dr/dropbear/package.nix
+++ b/pkgs/by-name/dr/dropbear/package.nix
@@ -18,13 +18,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dropbear";
-  version = "2026.94";
+  version = "2026.95";
 
   src = fetchFromGitHub {
     owner = "mkj";
     repo = "dropbear";
     tag = "DROPBEAR_${finalAttrs.version}";
-    hash = "sha256-AJ6JvTPhd+Y4xnIIVqbJiU1rkmRmojoZX3pwKV0qrxA=";
+    hash = "sha256-1ZzIZedRlah6WaTBCy7nLAtkwS9gtuUvIKL1OGZX9mg=";
   };
 
   patches = [
