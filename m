From: "Michael Paepcke" <git@paepcke.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/op/openwebstart/package.nix
Date: Thu, 17 Dec 2026 11:48:32 +0000
Message-ID: <603648.patch.bc1b1741743e@nixpkgs.nixlore.dev>
In-Reply-To: <603648@nixpkgs.nixlore.dev>
References: <603648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603648/commits/bc1b1741743ebecce2cdf53287cf39a3cbc2686a
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leonard Sheng Sheng Lee <leonard.sheng.sheng.lee@gmail.com>
---
 pkgs/by-name/op/openwebstart/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openwebstart/package.nix b/pkgs/by-name/op/openwebstart/package.nix
index 02afbc502323..4286d1ebac06 100644
--- a/pkgs/by-name/op/openwebstart/package.nix
+++ b/pkgs/by-name/op/openwebstart/package.nix
@@ -86,7 +86,7 @@ let
     meta = {
       description = "IcedTea-Web 2.x fat jar, the Java Web Start (JNLP) core used by OpenWebStart";
       homepage = "https://github.com/AdoptOpenJDK/IcedTea-Web";
-      changelog = "https://github.com/AdoptOpenJDK/IcedTea-Web/releases/tag/icedtea-web-${finalAttrs.version}";
+      changelog = "https://github.com/AdoptOpenJDK/IcedTea-Web/releases/tag/${finalAttrs.src.tag}";
       license = lib.licenses.WITH lib.licenses.gpl2Only lib.licenses.classpathException20;
       platforms = lib.platforms.linux;
       sourceProvenance = with lib.sourceTypes; [
