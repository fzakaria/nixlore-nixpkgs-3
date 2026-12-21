From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] zwave-js-ui: 11.27.3 -> 11.28.1
Date: Mon, 21 Dec 2026 21:35:11 +0000
Message-ID: <605724.patch.1ea6274df69a@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/1ea6274df69a5d65498fa1d471cd52678d1cc56c
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zw/zwave-js-ui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zw/zwave-js-ui/package.nix b/pkgs/by-name/zw/zwave-js-ui/package.nix
index 580f802a7ee0..b480c46a0e7f 100644
--- a/pkgs/by-name/zw/zwave-js-ui/package.nix
+++ b/pkgs/by-name/zw/zwave-js-ui/package.nix
@@ -7,15 +7,15 @@
 
 buildNpmPackage rec {
   pname = "zwave-js-ui";
-  version = "11.27.3";
+  version = "11.28.1";
 
   src = fetchFromGitHub {
     owner = "zwave-js";
     repo = "zwave-js-ui";
     tag = "v${version}";
-    hash = "sha256-kQ9aAus5ciBKh8ODvnrGdsbE0FVr4h59axH2YnNEz7g=";
+    hash = "sha256-WsLeUHDQs1jrRYKm9k++0hHM+TWCxCNCynH6iqe+Pqk=";
   };
-  npmDepsHash = "sha256-0orZlSdTBwpeWXcu3FMo7XWACcDF3rv14AI6X6AgJWo=";
+  npmDepsHash = "sha256-boNfAxqwB14e0SrH5CVMrYlT22SUcrYaMIcQTbCJDJA=";
 
   passthru.tests.zwave-js-ui = nixosTests.zwave-js-ui;
 
