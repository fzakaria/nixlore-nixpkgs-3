From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] Fix luakit description
Date: Sun, 08 Feb 2015 19:22:50 +0000
Message-ID: <6237.patch.f53e18fc4060@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/f53e18fc406087fef5d4c35a42d5591d9929ecd1
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/luakit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/luakit/default.nix b/pkgs/applications/networking/browsers/luakit/default.nix
index 241d3e7deac3..a3edaad37d40 100644
--- a/pkgs/applications/networking/browsers/luakit/default.nix
+++ b/pkgs/applications/networking/browsers/luakit/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
   name = "luakit-2012.09.13";
 
   meta = with stdenv.lib; {
-    description = "Fast, small, webkit based browser framework extensible in Lua.";
+    description = "Fast, small, webkit based browser framework extensible in Lua";
     homepage    = "http://luakit.org";
     license     = licenses.gpl3;
     maintainers = with maintainers; [ matthiasbeyer ];
