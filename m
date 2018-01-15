From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] mrtrix3: platforms to all
Date: Mon, 15 Jan 2018 08:06:42 +0000
Message-ID: <33892.patch.301a21f5c61a@nixpkgs.nixlore.dev>
In-Reply-To: <33892@nixpkgs.nixlore.dev>
References: <33892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33892/commits/301a21f5c61a5d8d1e0f409f87f671211d36aff6
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/mrtrix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/biology/mrtrix/default.nix b/pkgs/applications/science/biology/mrtrix/default.nix
index ea6134833424..4ee5e28f6683 100644
--- a/pkgs/applications/science/biology/mrtrix/default.nix
+++ b/pkgs/applications/science/biology/mrtrix/default.nix
@@ -63,6 +63,6 @@ stdenv.mkDerivation rec {
     homepage = http://www.mrtrix.org/;
     license = licenses.mpl20;
     maintainers = [ maintainers.ashgillman ];
-    platforms = platforms.linux;
-};
+    platforms = platforms.all;
+  };
 }
