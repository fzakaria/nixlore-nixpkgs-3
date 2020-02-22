From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] driftnet: 1.1.5 -> 1.3.0
Date: Sat, 22 Feb 2020 09:32:47 +0000
Message-ID: <80783.patch.83e98adbf872@nixpkgs.nixlore.dev>
In-Reply-To: <80783@nixpkgs.nixlore.dev>
References: <80783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80783/commits/83e98adbf872eb12ac0f9d75137374e697692ab8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/driftnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/driftnet/default.nix b/pkgs/tools/networking/driftnet/default.nix
index a0f5b5b08420..b03e70d91067 100644
--- a/pkgs/tools/networking/driftnet/default.nix
+++ b/pkgs/tools/networking/driftnet/default.nix
@@ -6,7 +6,7 @@ with lib;
 
 stdenv.mkDerivation {
   pname = "driftnet";
-  version = "1.1.5";
+  version = "1.3.0";
 
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "Driftnet watches network traffic, and picks out and displays JPEG and GIF images for display";
-    homepage = https://github.com/deiv/driftnet;
+    homepage = "https://github.com/deiv/driftnet";
     maintainers = with maintainers; [ offline ];
     platforms = platforms.linux;
     license = licenses.gpl2;
