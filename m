From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.csvw: 3.7.0 -> 5.0.0
Date: Fri, 08 May 2026 12:17:33 +0000
Message-ID: <518041.patch.f1ab1bb4f3fa@nixpkgs.nixlore.dev>
In-Reply-To: <518041@nixpkgs.nixlore.dev>
References: <518041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518041/commits/f1ab1bb4f3fad60e3d2cf266663566825174ab3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/csvw/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/csvw/default.nix b/pkgs/development/python-modules/csvw/default.nix
index 7c768d3b08e7..445dbf8d4042 100644
--- a/pkgs/development/python-modules/csvw/default.nix
+++ b/pkgs/development/python-modules/csvw/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "csvw";
-  version = "3.7.0";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cldf";
     repo = "csvw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HftvI4xJy/MX0WTIFNyZqNqIJIlHsWhhURpeQ1XqrT0=";
+    hash = "sha256-agQTxJUKQ3CdNX2fPeQqLWKFBnApMa8VTtwIp0n9b9E=";
   };
 
   postPatch = ''
