From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] libhttpserver: 2.0.1 -> 2.0.2
Date: Mon, 28 Dec 2026 00:55:02 +0000
Message-ID: <608285.patch.ceb24768ac62@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/ceb24768ac62084ec26eaaa70550d8ddfb30c46a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhttpserver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libhttpserver/package.nix b/pkgs/by-name/li/libhttpserver/package.nix
index 9b6fa0d75d98..caf04b8874e5 100644
--- a/pkgs/by-name/li/libhttpserver/package.nix
+++ b/pkgs/by-name/li/libhttpserver/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libhttpserver";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "etr";
     repo = "libhttpserver";
     rev = finalAttrs.version;
-    hash = "sha256-OhFDG4Ppu1J3YPfyW9/3pfI0K31h49pTRHooJaZFkNo=";
+    hash = "sha256-VXWyT4zSh4IHvnakSmwkRUfFK470Zm3H2pzVirmj5QY=";
   };
 
   nativeBuildInputs = [
