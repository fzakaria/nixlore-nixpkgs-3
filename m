From: "Benjamin" <notmeguy404@waifu.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simplescreenrecorder: add not3meguy to maintainers
Date: Thu, 24 Dec 2026 16:27:18 +0000
Message-ID: <606971.patch.575b2d4f841c@nixpkgs.nixlore.dev>
In-Reply-To: <606971@nixpkgs.nixlore.dev>
References: <606971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606971/commits/575b2d4f841c787e3ed0bfde4ff2e65bd5b75710
X-GitHub-Login: not3meguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simplescreenrecorder/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simplescreenrecorder/package.nix b/pkgs/by-name/si/simplescreenrecorder/package.nix
index c8e48e0a61d4..4df2742a828e 100644
--- a/pkgs/by-name/si/simplescreenrecorder/package.nix
+++ b/pkgs/by-name/si/simplescreenrecorder/package.nix
@@ -78,7 +78,9 @@ stdenv.mkDerivation {
     homepage = "https://maartenbaert.be/simplescreenrecorder";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      not3meguy
+    ];
   };
 }
 <<<<<<< Updated upstream
