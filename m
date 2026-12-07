From: "Harshith reddy" <me.harshithreddy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update package.nix
Date: Mon, 07 Dec 2026 09:45:31 +0000
Message-ID: <598685.patch.874a9832fbff@nixpkgs.nixlore.dev>
In-Reply-To: <598685@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685/commits/874a9832fbfff319b6e47a0cf7392822196d9576
X-GitHub-Login: NotHr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/za/zasper/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
index 72ab187c46d4..e8dff20acd43 100644
--- a/pkgs/by-name/za/zasper/package.nix
+++ b/pkgs/by-name/za/zasper/package.nix
@@ -73,7 +73,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "High-performance IDE for Jupyter notebooks";
     homepage = "https://zasper.io";
-    changelog = "https://github.com/zasper-io/zasper/blob/v${finalAttrs.version}/CHANGELOG.md";
+    changelog = "https://github.com/zasper-io/zasper/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ nothr ];
     mainProgram = "zasper";
