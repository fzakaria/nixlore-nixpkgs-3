From: "Andraz Brodnik" <brodul@brodul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix the hash for the new src
Date: Thu, 19 Feb 2015 18:10:09 +0000
Message-ID: <6456.patch.435d00be045e@nixpkgs.nixlore.dev>
In-Reply-To: <6456@nixpkgs.nixlore.dev>
References: <6456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6456/commits/435d00be045e79305b9b91076995f83833781fe8
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/scrolls/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/scrolls/default.nix b/pkgs/games/scrolls/default.nix
index 37aa8a57ea0a..f4bd0106a4ee 100644
--- a/pkgs/games/scrolls/default.nix
+++ b/pkgs/games/scrolls/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "http://download.scrolls.com/client/linux.tar.gz";
-    sha256 = "c94fd2181dfac708755f9d70fa91f6106acd124b6b01717641a4dc4240e7e2c0";
+    sha256 = "0gpwb8f1wrj6dfd9ffxga07whnxdgk66bj7j9gkbxlvrx3sj8zbp";
   };
 
   libPath = stdenv.lib.makeLibraryPath [
