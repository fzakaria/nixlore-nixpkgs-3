From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] f2: 2.2.2 -> 2.3.1
Date: Mon, 28 Dec 2026 23:46:30 +0000
Message-ID: <608731.patch.52e63d56cad3@nixpkgs.nixlore.dev>
In-Reply-To: <608731@nixpkgs.nixlore.dev>
References: <608731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608731/commits/52e63d56cad356c7818dd17231a1d1654e9d9798
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f2/f2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/f2/f2/package.nix b/pkgs/by-name/f2/f2/package.nix
index 5cadfa2b003e..f3fb7c775858 100644
--- a/pkgs/by-name/f2/f2/package.nix
+++ b/pkgs/by-name/f2/f2/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "f2";
-  version = "2.2.2";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "ayoisaiah";
     repo = "f2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Kjq3QTK8FE/UDjy1OAHkzHKuK2EBNHtfDQnFAlyWbYw=";
+    hash = "sha256-bqhX9rbQrFVzgytiQd+4iD1BuZFkcKs6djfx0fsEjkU=";
   };
 
-  vendorHash = "sha256-tkDcC/2EdeNC60vbbRJ3zlsXvOYYkjr0QYO/aeEtQS0=";
+  vendorHash = "sha256-tH75OI9fTMEKqoTrWgl0d0Jv/M8NNCM7iJOS73we/hI=";
 
   ldflags = [
     "-s"
