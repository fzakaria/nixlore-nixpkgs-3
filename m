From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] yaziPlugins.dupes: 0-unstable-2026-01-29 -> 0.2.2
Date: Mon, 14 Dec 2026 15:44:13 +0000
Message-ID: <602368.patch.f3f4da1980fd@nixpkgs.nixlore.dev>
In-Reply-To: <602368@nixpkgs.nixlore.dev>
References: <602368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602368/commits/f3f4da1980fda6288d3c14c666d468579eef905f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/mshnwq/dupes.yazi/compare/1edf7a406410d5d18b4fbda7b3540e35ab3ad5d6...588cea452a3d73165c99a52e6d1807ca682400c5
---
 pkgs/by-name/ya/yazi/plugins/dupes/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/dupes/default.nix b/pkgs/by-name/ya/yazi/plugins/dupes/default.nix
index 3cc44f895081..3b9970381640 100644
--- a/pkgs/by-name/ya/yazi/plugins/dupes/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/dupes/default.nix
@@ -7,13 +7,13 @@
 }:
 mkYaziPlugin {
   pname = "dupes.yazi";
-  version = "0-unstable-2026-01-29";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "mshnwq";
     repo = "dupes.yazi";
-    rev = "1edf7a406410d5d18b4fbda7b3540e35ab3ad5d6";
-    hash = "sha256-7x8N1heASHlYaLzzzdO4jm6IrTgqFbybp+I9EdF7c3M=";
+    tag = "v0.2.2";
+    hash = "sha256-0XJUQ3O68vQIWauRctlnbhM3YEbY1fyih6WYDCk8rjw=";
   };
 
   postPatch = ''
