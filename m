From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oelint-data: 1.7.0 -> 1.7.2
Date: Sat, 19 Dec 2026 04:05:55 +0000
Message-ID: <604507.patch.577a3ddaa889@nixpkgs.nixlore.dev>
In-Reply-To: <604507@nixpkgs.nixlore.dev>
References: <604507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604507/commits/577a3ddaa8891e0b6188b5516b0d2e98448ae3b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oelint-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oelint-data/default.nix b/pkgs/development/python-modules/oelint-data/default.nix
index 42e92981126b..e8c7ca0c0130 100644
--- a/pkgs/development/python-modules/oelint-data/default.nix
+++ b/pkgs/development/python-modules/oelint-data/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "oelint-data";
-  version = "1.7.0";
+  version = "1.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-data";
     tag = finalAttrs.version;
-    hash = "sha256-X3T6lMAfDoG+U2ri53Eiwi+Q+0SlKzni62IVPbd6HSw=";
+    hash = "sha256-3KlUUEc7VWemZ/qfXoG6t/Mds90jgfMv6CVWh5SRyZU=";
   };
 
   build-system = [
