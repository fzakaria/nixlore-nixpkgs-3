From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aio-pika: 10.2.3 -> 10.2.7
Date: Thu, 17 Dec 2026 03:38:03 +0000
Message-ID: <603497.patch.5af5ea0e39b6@nixpkgs.nixlore.dev>
In-Reply-To: <603497@nixpkgs.nixlore.dev>
References: <603497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603497/commits/5af5ea0e39b6482e52295a27474f4fb8c336b19f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aio-pika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
index 6a3e955956cd..1ae3db5901a9 100644
--- a/pkgs/development/python-modules/aio-pika/default.nix
+++ b/pkgs/development/python-modules/aio-pika/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aio-pika";
-  version = "10.2.3";
+  version = "10.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aio-pika";
     tag = finalAttrs.version;
-    hash = "sha256-UGYyx6Uu1eLBWEIAzwsS3DvPpcJ5DHWaHKlNpr+qq+Q=";
+    hash = "sha256-T3XYfMb21t6Pf8uNsedCODuMih45FuKIcwQWhDGS4FE=";
   };
 
   postPatch = ''
