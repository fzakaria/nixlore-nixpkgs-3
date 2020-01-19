From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/tools/misc/h/default.nix
Date: Sun, 19 Jan 2020 08:56:50 +0000
Message-ID: <78017.patch.1870e293e4a0@nixpkgs.nixlore.dev>
In-Reply-To: <78017@nixpkgs.nixlore.dev>
References: <78017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78017/commits/1870e293e4a08252b990af6b3f9ce9f33878007e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/tools/misc/h/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/h/default.nix b/pkgs/tools/misc/h/default.nix
index de6de44584ae..202302029736 100644
--- a/pkgs/tools/misc/h/default.nix
+++ b/pkgs/tools/misc/h/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "faster shell navigation of projects";
     homepage = "https://github.com/zimbatm/h";
-    license = stdenv.lib.licenses.mit;
+    license = licenses.mit;
     maintainers = [ stdenv.lib.maintainers.zimbatm ];
   };
 }
