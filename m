From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aio-geojson-client: 2026.6.0 -> 2026.12.0
Date: Sat, 26 Dec 2026 03:35:14 +0000
Message-ID: <607492.patch.a5d9ece7d398@nixpkgs.nixlore.dev>
In-Reply-To: <607492@nixpkgs.nixlore.dev>
References: <607492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607492/commits/a5d9ece7d398e0ed07741638339bca19777742d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/aio-geojson-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-geojson-client/default.nix b/pkgs/development/python-modules/aio-geojson-client/default.nix
index cd6bfd1923ea..e4c62e94004b 100644
--- a/pkgs/development/python-modules/aio-geojson-client/default.nix
+++ b/pkgs/development/python-modules/aio-geojson-client/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aio-geojson-client";
-  version = "2026.6.0";
+  version = "2026.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "exxamalte";
     repo = "python-aio-geojson-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gC6z3If8OJKDXqpBsWFMy5rYpeqZ2wjljw/dksD0XIU=";
+    hash = "sha256-5cFa1z++XWgBJBK1c7YEj4sAzGE6kii9Dhi7JmjAUr0=";
   };
 
   pythonRelaxDeps = [ "geojson" ];
