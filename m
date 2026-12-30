From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.feedparser-sgmllib: 2.1.0 -> 2.2.0
Date: Wed, 30 Dec 2026 22:21:54 +0000
Message-ID: <609591.patch.0e00e6abd16f@nixpkgs.nixlore.dev>
In-Reply-To: <609591@nixpkgs.nixlore.dev>
References: <609591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609591/commits/0e00e6abd16f68b07fcc8635da00ba32c08b6f29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/feedparser-sgmllib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/feedparser-sgmllib/default.nix b/pkgs/development/python-modules/feedparser-sgmllib/default.nix
index 41d1748ff1c4..2751b89a0ef9 100644
--- a/pkgs/development/python-modules/feedparser-sgmllib/default.nix
+++ b/pkgs/development/python-modules/feedparser-sgmllib/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "feedparser-sgmllib";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
   src = fetchPypi {
     pname = "feedparser_sgmllib";
     inherit version;
-    hash = "sha256-YfrPKRjEOJtbAHFPdsXgNDH/zZTNH1HWV+3WzXw5ZXk=";
+    hash = "sha256-Uxqesq1NkeSnv+vRvfu6fUa3LuVKeH1VzENc3CxFlUU=";
   };
   build-system = [ poetry-core ];
   dependencies = [ ];
