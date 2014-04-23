From: =?utf-8?q?Chadda=C3=AF_Fouch=C3=A9?= <chaddai.fouche@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Adding myself as maintainer of texstudio
Date: Wed, 23 Apr 2014 11:44:43 +0000
Message-ID: <2357.patch.600bd22f270a@nixpkgs.nixlore.dev>
In-Reply-To: <2357@nixpkgs.nixlore.dev>
References: <2357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2357/commits/600bd22f270ae4842d599d2799998f6a2c7b61ef
X-GitHub-Login: Chaddai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/texstudio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
index 01f290d9df89..cd7f0b78c235 100644
--- a/pkgs/applications/editors/texstudio/default.nix
+++ b/pkgs/applications/editors/texstudio/default.nix
@@ -28,5 +28,6 @@ stdenv.mkDerivation rec {
     homepage = "http://texstudio.sourceforge.net/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
+    maintainers = with maintainers; [ cfouche ];
   };
 }
