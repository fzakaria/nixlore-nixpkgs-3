From: "icyguider" <icyguider@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gvisor: add icyguider as maintainer
Date: Mon, 21 Dec 2026 16:19:46 +0000
Message-ID: <605604.patch.090fd5ac6b92@nixpkgs.nixlore.dev>
In-Reply-To: <605604@nixpkgs.nixlore.dev>
References: <605604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605604/commits/090fd5ac6b92d4ca02067dca18a92cd34db5a2ff
X-GitHub-Login: icyguider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221161946.SkBdLSiza0M8n9BpjoCU8LschIHzdBT6vWqTyhzUZ-4@z>

---
 pkgs/by-name/gv/gvisor/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index 8a92b984e5d7..1993b11b3607 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -114,7 +114,7 @@ buildGoModule {
     description = "Application Kernel for Containers";
     homepage = "https://github.com/google/gvisor";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ gpl ];
+    maintainers = with lib.maintainers; [ gpl icyguider ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
