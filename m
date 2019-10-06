From: "joncojonathan" <joncojonathan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zim: 0.71.1 -> 0.72 Version update
Date: Sun, 06 Oct 2019 13:51:07 +0000
Message-ID: <70529.patch.4400316445df@nixpkgs.nixlore.dev>
In-Reply-To: <70529@nixpkgs.nixlore.dev>
References: <70529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70529/commits/4400316445dfdc40385d8ce37af46c5798840271
X-GitHub-Login: joncojonathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/zim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/zim/default.nix b/pkgs/applications/office/zim/default.nix
index a41064666d58..90fc263c0f44 100644
--- a/pkgs/applications/office/zim/default.nix
+++ b/pkgs/applications/office/zim/default.nix
@@ -9,11 +9,11 @@
 
 python3Packages.buildPythonApplication rec {
   name = "zim-${version}";
-  version = "0.71.1";
+  version = "0.72.0";
 
   src = fetchurl {
     url = "http://zim-wiki.org/downloads/${name}.tar.gz";
-    sha256 = "0d7whwpbklkhamlvysa0yyix1hchkpdynimf3gp1xbibg8mqzbxc";
+    sha256 = "a1a93e17e19365d1e4c729739558fd2e68d7dcdef944d0198f481bf4ceab6fd8";
   };
 
   buildInputs = [ gtk3 gobject-introspection wrapGAppsHook ];
