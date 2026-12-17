From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.roman: 5.2 -> 5.3.post0
Date: Thu, 17 Dec 2026 21:32:53 +0000
Message-ID: <603944.patch.559515662ac6@nixpkgs.nixlore.dev>
In-Reply-To: <603944@nixpkgs.nixlore.dev>
References: <603944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603944/commits/559515662ac69f786cedf638f9eef487c40905ad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217213253.tTHhqn46StymDkE37kmzhRWQRmHcEvRiV6yyN4E3Whg@z>

---
 pkgs/development/python-modules/roman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/roman/default.nix b/pkgs/development/python-modules/roman/default.nix
index fbf8712820e5..13b0baba26ae 100644
--- a/pkgs/development/python-modules/roman/default.nix
+++ b/pkgs/development/python-modules/roman/default.nix
@@ -7,7 +7,7 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  version = "5.2";
+  version = "5.3.post0";
   pname = "roman";
   pyproject = true;
 
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
     owner = "zopefoundation";
     repo = "roman";
     tag = finalAttrs.version;
-    hash = "sha256-ZtwHlS3V18EqDXJxTTwfUdtOvyQg9GbSArV7sOs1b38=";
+    hash = "sha256-WAT0TLCP0RzBAk5eQq8GwpoGFTyJMMjjwWvUDTVNecM=";
   };
 
   build-system = [ setuptools_80 ];
