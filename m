From: "icyguider" <icyguider@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix formatting for gvisor maintainers list
Date: Mon, 21 Dec 2026 16:19:47 +0000
Message-ID: <605604.patch.83369cf07bae@nixpkgs.nixlore.dev>
In-Reply-To: <605604@nixpkgs.nixlore.dev>
References: <605604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605604/commits/83369cf07bae527bb01639d7f94c5a66ed04efde
X-GitHub-Login: icyguider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvisor/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index 1993b11b3607..2007acf0004e 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -114,7 +114,10 @@ buildGoModule {
     description = "Application Kernel for Containers";
     homepage = "https://github.com/google/gvisor";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ gpl icyguider ];
+    maintainers = with lib.maintainers; [
+      gpl
+      icyguider
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
