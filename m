From: "Michael Paepcke" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/ru/rustpbx/package.nix
Date: Tue, 08 Dec 2026 08:42:19 +0000
Message-ID: <599123.patch.f58a93ef2233@nixpkgs.nixlore.dev>
In-Reply-To: <599123@nixpkgs.nixlore.dev>
References: <599123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599123/commits/f58a93ef22332acfe9a96e561931a5a404861160
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/ru/rustpbx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustpbx/package.nix b/pkgs/by-name/ru/rustpbx/package.nix
index a274657ee6f5..bb15a4b32152 100644
--- a/pkgs/by-name/ru/rustpbx/package.nix
+++ b/pkgs/by-name/ru/rustpbx/package.nix
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "A PBX written by rust";
     homepage = "https://github.com/restsend/rustpbx";
-    changelog = "https://github.com/restsend/rustpbx/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/restsend/rustpbx/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ paepcke ];
     mainProgram = "rustpbx";
