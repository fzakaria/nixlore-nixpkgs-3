From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfarranger: 1.4.2 -> 1.5.0
Date: Wed, 15 Apr 2020 12:42:19 +0000
Message-ID: <85298.patch.5d38dc7f1bdc@nixpkgs.nixlore.dev>
In-Reply-To: <85298@nixpkgs.nixlore.dev>
References: <85298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85298/commits/5d38dc7f1bdcf150bdc9b6f464cb616b2efbfd30
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/jeromerobert/pdfarranger/releases/tag/1.5.0
---
 pkgs/applications/misc/pdfarranger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/pdfarranger/default.nix b/pkgs/applications/misc/pdfarranger/default.nix
index 58d889484d6f..a06bb47efa4f 100644
--- a/pkgs/applications/misc/pdfarranger/default.nix
+++ b/pkgs/applications/misc/pdfarranger/default.nix
@@ -5,13 +5,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pdfarranger";
-  version = "1.4.2";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "jeromerobert";
     repo = pname;
     rev = version;
-    sha256 = "11q14pxyp5z4y3gabjnis3ip3xss6n94zjl42akwf27dxgxlpcjk";
+    sha256 = "0z62rma6ikfpbyzykx97i6ss8va8llc6zk04pz8wlbb39y2h6fxz";
   };
 
   nativeBuildInputs = [
