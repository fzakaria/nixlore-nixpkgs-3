From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lifx-async: 8.1.3 -> 8.1.4
Date: Tue, 15 Dec 2026 09:52:50 +0000
Message-ID: <602707.patch.5426eaec0cac@nixpkgs.nixlore.dev>
In-Reply-To: <602707@nixpkgs.nixlore.dev>
References: <602707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602707/commits/5426eaec0cac12fbf0f518290e894c2b2e8c6321
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lifx-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lifx-async/default.nix b/pkgs/development/python-modules/lifx-async/default.nix
index c120273b5d2b..b45ba06b406a 100644
--- a/pkgs/development/python-modules/lifx-async/default.nix
+++ b/pkgs/development/python-modules/lifx-async/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lifx-async";
-  version = "8.1.3";
+  version = "8.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Djelibeybi";
     repo = "lifx-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5S+NeACieMwL5Pm6e86gGJjFM5hqcGMiye4jZPLxdbs=";
+    hash = "sha256-ZbaSVqPs8c7UOsiYy6iuZbTjLrh5L5cSP2/09McNmds=";
   };
 
   build-system = [ hatchling ];
