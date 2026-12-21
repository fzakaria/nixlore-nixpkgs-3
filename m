From: "icyguider" <icyguider@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gvisor: add icyguider as maintainer
Date: Mon, 21 Dec 2026 16:19:46 +0000
Message-ID: <605604.patch.4487e6972ee9@nixpkgs.nixlore.dev>
In-Reply-To: <605604@nixpkgs.nixlore.dev>
References: <605604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605604/commits/4487e6972ee94975d68c486f0233e012ab4b7b6e
X-GitHub-Login: icyguider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvisor/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index 8a92b984e5d7..2007acf0004e 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -114,7 +114,10 @@ buildGoModule {
     description = "Application Kernel for Containers";
     homepage = "https://github.com/google/gvisor";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ gpl ];
+    maintainers = with lib.maintainers; [
+      gpl
+      icyguider
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
