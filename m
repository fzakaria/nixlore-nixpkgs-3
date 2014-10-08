From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add license for svg2tikz
Date: Wed, 08 Oct 2014 13:44:11 +0000
Message-ID: <4423.patch.ed8ced514ad6@nixpkgs.nixlore.dev>
In-Reply-To: <4423@nixpkgs.nixlore.dev>
References: <4423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4423/commits/ed8ced514ad6767058b28df5064f08ba7530990c
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4db9841d7132..97af3899a644 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11108,6 +11108,7 @@ let
     meta = {
       homepage = https://github.com/kjellmf/svg2tikz;
       description = "An SVG to TikZ converter";
+      license = stdenv.lib.licenses.gpl2Plus;
       maintainers =  with pkgs.stdenv.lib.maintainers; [gal_bolle];
     };
   };
