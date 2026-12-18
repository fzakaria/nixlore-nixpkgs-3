From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-newt: 1.20.1 -> 1.22.2
Date: Fri, 18 Dec 2026 08:56:58 +0000
Message-ID: <604108.patch.c4b10f0b3499@nixpkgs.nixlore.dev>
In-Reply-To: <604108@nixpkgs.nixlore.dev>
References: <604108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604108/commits/c4b10f0b34998a653ab60f951ecee9faf24379ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-newt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
index 14a6b16782d5..5ce56718ca12 100644
--- a/pkgs/by-name/fo/fosrl-newt/package.nix
+++ b/pkgs/by-name/fo/fosrl-newt/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "newt";
-  version = "1.20.1";
+  version = "1.22.2";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "newt";
     tag = finalAttrs.version;
-    hash = "sha256-S/ZQR0/1BFoqapk2kkzO9ahK09vSLT9C9YUblBnr08Y=";
+    hash = "sha256-en7o/VKg5HTfzWs+lz+P+ahaugmzSxyi/NuBqsHj534=";
   };
 
-  vendorHash = "sha256-AYihZwCkuxRcHqMDnQJJEvbcSxPLLf3ws/vW+1qJBig=";
+  vendorHash = "sha256-6102OzGYL3esWPLTwh5ZRpJuskFxeeXqVxa1hLL7+oU=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
