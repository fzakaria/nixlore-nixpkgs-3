From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] acgtk: split name into pname & version
Date: Mon, 02 Mar 2020 17:07:46 +0000
Message-ID: <81539.patch.940f92bce546@nixpkgs.nixlore.dev>
In-Reply-To: <81539@nixpkgs.nixlore.dev>
References: <81539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81539/commits/940f92bce54609599610196ba4d1019d9a17556f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/applications/science/logic/acgtk/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/acgtk/default.nix b/pkgs/applications/science/logic/acgtk/default.nix
index 33e57f6731f3..b7dc95712476 100644
--- a/pkgs/applications/science/logic/acgtk/default.nix
+++ b/pkgs/applications/science/logic/acgtk/default.nix
@@ -2,7 +2,8 @@
 
 stdenv.mkDerivation {
 
-  name = "acgtk-1.5.1";
+  pname = "acgtk";
+  version = "1.5.1";
 
   src = fetchurl {
     url = https://acg.loria.fr/software/acg-1.5.1-20191113.tar.gz;
