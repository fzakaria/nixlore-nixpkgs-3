From: "buffet" <niclas@countingsort.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fixed homepage
Date: Fri, 25 Jan 2019 08:38:44 +0000
Message-ID: <54568.patch.954e9f26c3e3@nixpkgs.nixlore.dev>
In-Reply-To: <54568@nixpkgs.nixlore.dev>
References: <54568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54568/commits/954e9f26c3e3371352ddc252e8055ef167a71398
X-GitHub-Login: buffet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/slurp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/slurp/default.nix b/pkgs/tools/misc/slurp/default.nix
index 1188251d8374..a729ea6381ac 100644
--- a/pkgs/tools/misc/slurp/default.nix
+++ b/pkgs/tools/misc/slurp/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Grab images from a Wayland compositor";
-    homepage = https://github.com/emersion/grim;
+    homepage = https://github.com/emersion/slurp;
     license = licenses.mit;
     platforms = platforms.linux;
     maintainers = with maintainers; [ buffet ];
