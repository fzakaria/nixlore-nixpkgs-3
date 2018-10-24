From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/homely/default.nix
Date: Wed, 24 Oct 2018 17:02:37 +0000
Message-ID: <49054.patch.d2b96b1028fd@nixpkgs.nixlore.dev>
In-Reply-To: <49054@nixpkgs.nixlore.dev>
References: <49054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49054/commits/d2b96b1028fd75607ed8336e2282f4e7fb915ff1
X-GitHub-Login: lokke-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/applications/misc/homely/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/homely/default.nix b/pkgs/applications/misc/homely/default.nix
index 5782d007417d..bfb5f13b2192 100644
--- a/pkgs/applications/misc/homely/default.nix
+++ b/pkgs/applications/misc/homely/default.nix
@@ -20,7 +20,7 @@ pythonPackages.buildPythonApplication rec {
   meta = with stdenv.lib; {
     description = "Dotfile management utility written in python";
     license = licenses.mit;
-    homepage = https://homely.readthedocs.io;
+    homepage = "https://homely.readthedocs.io";
     maintainers = [ maintainers.lokke ];
   };
 }
