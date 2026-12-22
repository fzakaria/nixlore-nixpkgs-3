From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/33] torctl: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:42 +0000
Message-ID: <606072.patch.16236aacb578@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/16236aacb57858a41005b3b7af1e95506eac9f91
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/torctl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/torctl/package.nix b/pkgs/by-name/to/torctl/package.nix
index 5bcb7a5f48e9..ca94c542290f 100644
--- a/pkgs/by-name/to/torctl/package.nix
+++ b/pkgs/by-name/to/torctl/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Script to redirect all traffic through tor network including dns queries for anonymizing entire system";
     homepage = "https://github.com/BlackArch/torctl";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "torctl";
     platforms = lib.platforms.all;
   };
