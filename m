From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spigot: 20240909.f158e08 -> 20261009.b2c2295
Date: Fri, 25 Dec 2026 19:47:14 +0000
Message-ID: <607354.patch.7bbbb0118d3c@nixpkgs.nixlore.dev>
In-Reply-To: <607354@nixpkgs.nixlore.dev>
References: <607354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607354/commits/7bbbb0118d3c68b081c573c63b0cdf9a6b72707e
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/sp/spigot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spigot/package.nix b/pkgs/by-name/sp/spigot/package.nix
index 0b7f02c063ca..ce5ffb1136f3 100644
--- a/pkgs/by-name/sp/spigot/package.nix
+++ b/pkgs/by-name/sp/spigot/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spigot";
-  version = "20240909.f158e08";
+  version = "20261009.b2c2295";
 
   src = fetchurl {
     url = "https://www.chiark.greenend.org.uk/~sgtatham/spigot/spigot-${finalAttrs.version}.tar.gz";
-    hash = "sha256-8re4ubDgsTjc/WrE60b6eXBrGEJSKJTEXd/XMdJ79nM=";
+    hash = "sha256-JDPE4fZCSPbtZarMefVgc2BBLprKAc1S6r7IoG7DMa4=";
   };
 
   nativeBuildInputs = [
