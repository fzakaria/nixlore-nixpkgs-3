From: "Daniel Kuehn" <daniel@kuehn.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] sheepdog: Fix missing semicolon
Date: Mon, 02 Oct 2017 16:34:15 +0000
Message-ID: <30025.patch.c358a78ce011@nixpkgs.nixlore.dev>
In-Reply-To: <30025@nixpkgs.nixlore.dev>
References: <30025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30025/commits/c358a78ce011f019c44fc7a14707b47cd7302479
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/sheepdog/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/sheepdog/default.nix b/pkgs/tools/filesystems/sheepdog/default.nix
index 557644b7eea8..47bc14ddf2cf 100644
--- a/pkgs/tools/filesystems/sheepdog/default.nix
+++ b/pkgs/tools/filesystems/sheepdog/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   meta = {
-    description = "Distributed storage system for KVM"
+    description = "Distributed storage system for KVM";
 
     longDescription =
       ''
