From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/45] librecad: 2.2.1.6 -> 2.2.1.7
Date: Sat, 08 Aug 2026 19:58:21 +0000
Message-ID: <550583.patch.789406a3d651@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/789406a3d651e2b696b9d6e57a4fe2fc80064f47
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librecad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librecad/package.nix b/pkgs/by-name/li/librecad/package.nix
index 1cce5d66dadc..7a01ad5ae405 100644
--- a/pkgs/by-name/li/librecad/package.nix
+++ b/pkgs/by-name/li/librecad/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "librecad";
-  version = "2.2.1.6";
+  version = "2.2.1.7";
 
   src = fetchFromGitHub {
     owner = "LibreCAD";
     repo = "LibreCAD";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-84VHKXzGPTd5fZbtCjCXrnBbNOmFz9eSIUvnkDZKXFM=";
+    hash = "sha256-uvz3LwXYOGRDEacrAc6rJgo1i+t1pgufnaKWZKNLrmI=";
   };
 
   buildInputs = [
