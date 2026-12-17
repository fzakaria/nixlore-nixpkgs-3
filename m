From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fritz-exporter: 4.0.3 -> 4.1.0
Date: Thu, 17 Dec 2026 14:48:27 +0000
Message-ID: <603802.patch.92147926e7b3@nixpkgs.nixlore.dev>
In-Reply-To: <603802@nixpkgs.nixlore.dev>
References: <603802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603802/commits/92147926e7b37c7e96ef590e25c94c597dd2c013
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pdreker/fritz_exporter/compare/fritzexporter-v4.0.3...fritzexporter-v4.1.0

Changelog: https://github.com/pdreker/fritz_exporter/blob/fritzexporter-v4.1.0/CHANGELOG.md
---
 pkgs/by-name/fr/fritz-exporter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/fritz-exporter/package.nix b/pkgs/by-name/fr/fritz-exporter/package.nix
index 4246be6147de..67e5a921eb76 100644
--- a/pkgs/by-name/fr/fritz-exporter/package.nix
+++ b/pkgs/by-name/fr/fritz-exporter/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fritz-exporter";
-  version = "4.0.3";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdreker";
     repo = "fritz_exporter";
     tag = "fritzexporter-v${finalAttrs.version}";
-    hash = "sha256-bt5ab3ozAISsM3NiUiOHhFdwXtopKaops3jps7Bu7UQ=";
+    hash = "sha256-zGWCaBT4QUBULeXo6+CXqMgktPwXoTj2V50LDOvm9+Q=";
   };
 
   postPatch = ''
