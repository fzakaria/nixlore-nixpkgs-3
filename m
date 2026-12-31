From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/74] fosrl-newt: 1.20.1 -> 1.23.0
Date: Thu, 31 Dec 2026 04:00:14 +0000
Message-ID: <609704.patch.0ebd4c20f8bb@nixpkgs.nixlore.dev>
In-Reply-To: <609704@nixpkgs.nixlore.dev>
References: <609704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609704/commits/0ebd4c20f8bbe7e1ff8ee663a18ff36c2102a1c2
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-newt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
index 14a6b16782d5..06b056b31ac7 100644
--- a/pkgs/by-name/fo/fosrl-newt/package.nix
+++ b/pkgs/by-name/fo/fosrl-newt/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "newt";
-  version = "1.20.1";
+  version = "1.23.0";
 
   src = fetchFromGitHub {
     owner = "fosrl";
     repo = "newt";
     tag = finalAttrs.version;
-    hash = "sha256-S/ZQR0/1BFoqapk2kkzO9ahK09vSLT9C9YUblBnr08Y=";
+    hash = "sha256-wzcAi41PSf6XpLzJhC4J3YRR8oZ0r7noo6kb2IJa7lY=";
   };
 
-  vendorHash = "sha256-AYihZwCkuxRcHqMDnQJJEvbcSxPLLf3ws/vW+1qJBig=";
+  vendorHash = "sha256-6102OzGYL3esWPLTwh5ZRpJuskFxeeXqVxa1hLL7+oU=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
