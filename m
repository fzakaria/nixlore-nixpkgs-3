From: =?utf-8?q?G=C3=A1bor_Lehel?= <glaebhoerl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teamviewer: update sha256. closes #11840
Date: Mon, 21 Dec 2015 22:28:09 +0000
Message-ID: <11872.patch.1c04f38e4450@nixpkgs.nixlore.dev>
In-Reply-To: <11872@nixpkgs.nixlore.dev>
References: <11872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11872/commits/1c04f38e44508e92165d6c6132233377eeb392cd
X-GitHub-Login: glaebhoerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/teamviewer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index 44adfba30da3..47130ca12aec 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
     # There is a 64-bit package, but it has no differences apart from Debian dependencies.
     # Generic versioned packages (teamviewer_${version}_i386.tar.xz) are not available for some reason.
     url = "http://download.teamviewer.com/download/teamviewer_${version}_i386.deb";
-    sha256 = "1430dimcv69plpj0ad0wsn10k15x9fwlk6fiq7yz51qbcr5l9wk6";
+    sha256 = "0j4al1wns22aaxn78s1c99kxxvkffi8lpdqk780h0nx2g4vcj96n";
   };
 
   unpackPhase = ''
