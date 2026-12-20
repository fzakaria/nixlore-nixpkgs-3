From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.proton-vpn-api-core: 6.3.0 -> 7.0.0
Date: Sun, 20 Dec 2026 02:28:52 +0000
Message-ID: <604910.patch.e3dc502485eb@nixpkgs.nixlore.dev>
In-Reply-To: <604910@nixpkgs.nixlore.dev>
References: <604910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604910/commits/e3dc502485ebead2e94a31fa99e01bbf0fe561a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proton-vpn-api-core/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
index 06848bd59122..7e65da8eb8d2 100644
--- a/pkgs/development/python-modules/proton-vpn-api-core/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
@@ -35,19 +35,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "proton-vpn-api-core";
-  version = "6.3.0";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-vpn-api-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-26m09Z6TfF24oqE9nbQG8ZX3wIUN4YUOtMegty7x2vU=";
+    hash = "sha256-7LmViJBXvEaVgmWIh0ZbFnLZam8YnAFT+D1uhBzdXjo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-dn59sbkSuIQJd6+jiqLDPSKENWl9NidHxisXRkIYrZs=";
+    hash = "sha256-ox61x2w93cTjUCNLj5Oh2JEy9xNUZqdums/CI6z6JTo=";
   };
 
   # https://github.com/ProtonVPN/python-proton-vpn-api-core/issues/44
