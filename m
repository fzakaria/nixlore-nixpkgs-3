From: "Antonio Spadaro" <9268789+ilovelinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/33] rainbowcrack: remove tochiaha from maintainers
Date: Tue, 22 Dec 2026 19:13:37 +0000
Message-ID: <606072.patch.9772c7f95d96@nixpkgs.nixlore.dev>
In-Reply-To: <606072@nixpkgs.nixlore.dev>
References: <606072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606072/commits/9772c7f95d965f4aa9e52ce8947ad8d7a7371540
X-GitHub-Login: ilovelinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rainbowcrack/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rainbowcrack/package.nix b/pkgs/by-name/ra/rainbowcrack/package.nix
index 40ddf8df8963..872a0d588db9 100644
--- a/pkgs/by-name/ra/rainbowcrack/package.nix
+++ b/pkgs/by-name/ra/rainbowcrack/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Rainbow table generator used for password cracking";
     homepage = "http://project-rainbowcrack.com";
-    maintainers = with lib.maintainers; [ tochiaha ];
+    maintainers = [ ];
     license = lib.licenses.unfree;
     mainProgram = "rcrack";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
