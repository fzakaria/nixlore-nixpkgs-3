From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fixup! fixup! diary: init at 0.3
Date: Sun, 14 May 2017 16:06:41 +0000
Message-ID: <25783.patch.46398d5e0f70@nixpkgs.nixlore.dev>
In-Reply-To: <25783@nixpkgs.nixlore.dev>
References: <25783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25783/commits/46398d5e0f70cacdd9b94e777e42343e83ebf74c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/diary/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/diary/default.nix b/pkgs/applications/misc/diary/default.nix
index 4e69b6d4aada..66a4c8926d80 100644
--- a/pkgs/applications/misc/diary/default.nix
+++ b/pkgs/applications/misc/diary/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses readline ];
 
-  preInstalledPhase = ''
+  preInstall = ''
     mkdir $out/bin -p
     mkdir $out/share/man/ -p
   '';
