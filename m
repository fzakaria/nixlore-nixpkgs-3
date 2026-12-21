From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] luaPackages.fzf-lua: 0.0.2786-1 -> 0.0.2792-1
Date: Mon, 21 Dec 2026 21:35:19 +0000
Message-ID: <605724.patch.c8b96da534d6@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/c8b96da534d618a5746229cff3ac4d0900bde551
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/generated-packages.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 5b89a379f628..054909f64031 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1140,15 +1140,15 @@ final: prev: {
     }:
     buildLuarocksPackage {
       pname = "fzf-lua";
-      version = "0.0.2786-1";
+      version = "0.0.2792-1";
       knownRockspec =
         (fetchurl {
-          url = "mirror://luarocks/fzf-lua-0.0.2786-1.rockspec";
-          sha256 = "1l9b90v62vlc78w58vdf9gcz8saxbp6dmp6s8zwwgqlx9p8x8hbz";
+          url = "mirror://luarocks/fzf-lua-0.0.2792-1.rockspec";
+          sha256 = "1id27a2l35rilqdf6wm60xsbz1i23s2rlj1vhy15990j89zkh587";
         }).outPath;
       src = fetchzip {
-        url = "https://github.com/ibhagwan/fzf-lua/archive/ab9617d6f61075aec53d648416d61aa9c0b1f8cf.zip";
-        sha256 = "04n5m10nc6xcijpqvr31p5p858wdl2wpa81lq6cy87rmczn6si2i";
+        url = "https://github.com/ibhagwan/fzf-lua/archive/eabc3960f3b6748f4d799ab7d5774538b5150f4c.zip";
+        sha256 = "1fzx43989j7r3avy2llhl695x21p3pd2j42d8is3ac3mqhk5lpdg";
       };
 
       disabled = luaOlder "5.1";
