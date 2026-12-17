From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aio-pika: 10.2.3 -> 10.2.8
Date: Thu, 17 Dec 2026 03:38:03 +0000
Message-ID: <603497.patch.afb2a34eb471@nixpkgs.nixlore.dev>
In-Reply-To: <603497@nixpkgs.nixlore.dev>
References: <603497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603497/commits/afb2a34eb471f96320a8873458618238fb199d3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aio-pika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
index 6a3e955956cd..692e22f20c77 100644
--- a/pkgs/development/python-modules/aio-pika/default.nix
+++ b/pkgs/development/python-modules/aio-pika/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aio-pika";
-  version = "10.2.3";
+  version = "10.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aio-pika";
     tag = finalAttrs.version;
-    hash = "sha256-UGYyx6Uu1eLBWEIAzwsS3DvPpcJ5DHWaHKlNpr+qq+Q=";
+    hash = "sha256-5aQooctuMUEvLJfylbdUIRgo5eOtRUzexBzvAnzIbck=";
   };
 
   postPatch = ''
