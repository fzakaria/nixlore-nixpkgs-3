From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ucs-fonts: add license and homepage
Date: Mon, 17 Feb 2020 16:08:29 +0000
Message-ID: <80366.patch.789182cb8f20@nixpkgs.nixlore.dev>
In-Reply-To: <80366@nixpkgs.nixlore.dev>
References: <80366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80366/commits/789182cb8f2024c83a2ea8fb0bc309be51dc7d0b
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/ucs-fonts/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/data/fonts/ucs-fonts/default.nix b/pkgs/data/fonts/ucs-fonts/default.nix
index 0ea0363763dc..7f808af18f24 100644
--- a/pkgs/data/fonts/ucs-fonts/default.nix
+++ b/pkgs/data/fonts/ucs-fonts/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation {
   outputHash = "12fh3kbsib0baqwk6148fnzqrj9gs4vnl7yd5n9km72sic1z1xwk";
 
   meta = with stdenv.lib; {
+    homepage = https://www.cl.cam.ac.uk/~mgk25/ucs-fonts.html;
     description = "Unicode bitmap fonts";
     maintainers = [ maintainers.raskin ];
     platforms = platforms.all;
