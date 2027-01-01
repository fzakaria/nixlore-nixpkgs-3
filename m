From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] andcli: 2.9.1 -> 2.9.2
Date: Fri, 01 Jan 2027 10:31:49 +0000
Message-ID: <610102.patch.89ca50a66ac9@nixpkgs.nixlore.dev>
In-Reply-To: <610102@nixpkgs.nixlore.dev>
References: <610102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610102/commits/89ca50a66ac98573e6650a92865b2801f4c0d44b
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/andcli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/andcli/package.nix b/pkgs/by-name/an/andcli/package.nix
index d56bdee74157..4be4af53f3e6 100644
--- a/pkgs/by-name/an/andcli/package.nix
+++ b/pkgs/by-name/an/andcli/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "andcli";
-  version = "2.9.1";
+  version = "2.9.2";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ buildGoModule (finalAttrs: {
     owner = "tjblackheart";
     repo = "andcli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N/CKAtHLhUhAi6eSyS/tgADYGLeCPcw5BGLJKmqyWyc=";
+    hash = "sha256-GMvQxb5ZFrI4zlOaKdf6X7ZkOGF+JLGxW7JFMKYxkAw=";
   };
 
-  vendorHash = "sha256-+qz2vIh4GTkdmhjGvYqJYZ9ZMI9f+yXObmyGHk/5Cyg=";
+  vendorHash = "sha256-h4TGolSRGUYHb26BIxE18uizOD3d8eDQZp7ILzxuJJk=";
 
   ldflags = [
     "-s"
