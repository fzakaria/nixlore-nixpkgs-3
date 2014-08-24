From: "Philip Horger" <campadrenalin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pnmixer: Add description field
Date: Sun, 24 Aug 2014 02:05:45 +0000
Message-ID: <3749.patch.b724291a6301@nixpkgs.nixlore.dev>
In-Reply-To: <3749@nixpkgs.nixlore.dev>
References: <3749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3749/commits/b724291a63015fa49546e5ca93a1cffb35054e35
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/pnmixer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/pnmixer/default.nix b/pkgs/tools/audio/pnmixer/default.nix
index c32f39eec086..4d966eb5e971 100644
--- a/pkgs/tools/audio/pnmixer/default.nix
+++ b/pkgs/tools/audio/pnmixer/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "";
+    description = "ALSA mixer for the system tray.";
     license = licenses.gpl3;
     maintainers = with maintainers; [ campadrenalin ];
     platforms = platforms.linux;
