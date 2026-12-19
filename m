From: "yarncat" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fast: add changelog
Date: Sat, 19 Dec 2026 17:58:07 +0000
Message-ID: <604744.patch.3e378d0cd85e@nixpkgs.nixlore.dev>
In-Reply-To: <604744@nixpkgs.nixlore.dev>
References: <604744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604744/commits/3e378d0cd85ea7c2ca7e65873452187d50a4fec2
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fast/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fa/fast/package.nix b/pkgs/by-name/fa/fast/package.nix
index c9835f77a0d0..5a752d210d3f 100644
--- a/pkgs/by-name/fa/fast/package.nix
+++ b/pkgs/by-name/fa/fast/package.nix
@@ -20,6 +20,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/maaslalani/fast";
+    changelog = "https://github.com/maaslalani/fast/releases/tag/${finalAttrs.src.tag}";
     description = "Internet speed test in your terminal";
     license = lib.licenses.mit;
     mainProgram = "fast";
