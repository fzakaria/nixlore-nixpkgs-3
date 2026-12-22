From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/33] hellmaker: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:33 +0000
Message-ID: <606072.patch.44d6448f15a9@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/44d6448f15a9864d8b6e9cbdaeb3e8f4177ed851
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hellmaker/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hellmaker/package.nix b/pkgs/by-name/he/hellmaker/package.nix
index a8a6d6c1bbe8..0031fbb89db8 100644
--- a/pkgs/by-name/he/hellmaker/package.nix
+++ b/pkgs/by-name/he/hellmaker/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     description = "Generate FUD backdoors";
     homepage = "https://github.com/0xNinjaCyclone/hellMaker";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     mainProgram = "hellmaker";
     platforms = lib.platforms.all;
   };
