From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.monarchmoneycommunity: 1.6.0 -> 1.7.1
Date: Sun, 27 Dec 2026 19:30:11 +0000
Message-ID: <608182.patch.1b78f9de58c3@nixpkgs.nixlore.dev>
In-Reply-To: <608182@nixpkgs.nixlore.dev>
References: <608182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608182/commits/1b78f9de58c383727a920f09326338b771fe3092
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/monarchmoneycommunity/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/monarchmoneycommunity/default.nix b/pkgs/development/python-modules/monarchmoneycommunity/default.nix
index ed767933575d..da469f643e64 100644
--- a/pkgs/development/python-modules/monarchmoneycommunity/default.nix
+++ b/pkgs/development/python-modules/monarchmoneycommunity/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "monarchmoneycommunity";
-  version = "1.6.0";
+  version = "1.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bradleyseanf";
     repo = "monarchmoneycommunity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xy/Qk0lbr/RGRpQy4B88mN8iyxp2ONh9yknVRmaANuY=";
+    hash = "sha256-K212GU0TxiC/S1DCVIxfYIs+8ydQOzTLoehwpFeB1uc=";
   };
 
   build-system = [ setuptools ];
