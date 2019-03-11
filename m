From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kicad-with-3dpackages: rename to kicad-with-packages3d
Date: Mon, 11 Mar 2019 21:22:06 +0000
Message-ID: <57452.patch.38b329214978@nixpkgs.nixlore.dev>
In-Reply-To: <57452@nixpkgs.nixlore.dev>
References: <57452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57452/commits/38b329214978cae22da57465b9b88068cfab6b3f
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 555acfe68d9b..6dc2f333519a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22031,7 +22031,7 @@ in
     wxGTK = wxGTK30;
     boost = boost160;
   };
-  kicad-with-3dpackages = kicad.override { with3DPackages = true; };
+  kicad-with-packages3d = kicad.override { with3DPackages = true; };
 
   kicad-unstable = python.pkgs.callPackage ../applications/science/electronics/kicad/unstable.nix {
     wxGTK = wxGTK30;
