From: "Michael Paepcke" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/op/openwebstart/package.nix
Date: Thu, 17 Dec 2026 11:48:31 +0000
Message-ID: <603648.patch.83c9a47cc526@nixpkgs.nixlore.dev>
In-Reply-To: <603648@nixpkgs.nixlore.dev>
References: <603648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603648/commits/83c9a47cc526f59465c45b05a18457febef5cd22
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/op/openwebstart/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openwebstart/package.nix b/pkgs/by-name/op/openwebstart/package.nix
index 94904ff3445b..02afbc502323 100644
--- a/pkgs/by-name/op/openwebstart/package.nix
+++ b/pkgs/by-name/op/openwebstart/package.nix
@@ -243,7 +243,7 @@ maven.buildMavenPackage (finalAttrs: {
       `~/.config/icedtea-web/deployment.properties`) to use the nixpkgs JDK.
     '';
     homepage = "https://openwebstart.com/";
-    changelog = "https://github.com/karakun/OpenWebStart/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/karakun/OpenWebStart/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.WITH lib.licenses.gpl2Only lib.licenses.classpathException20;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ paepcke ];
