From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] luarocks-packages.csv: Add remaining manual Lua expression packages
Date: Fri, 14 Jun 2019 02:27:11 +0000
Message-ID: <63108.patch.b7e6161b4dec@nixpkgs.nixlore.dev>
In-Reply-To: <63108@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108/commits/b7e6161b4dec02b3280bcde7c30679f95ef278f2
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And their deps.
---
 maintainers/scripts/luarocks-packages.csv | 25 +++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index e0283e8f67ce..57d08b3649a1 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -3,9 +3,13 @@ ansicolors,,,,,
 argparse,,,,,
 basexx,,,,,
 binaryheap,,,,,vcunat
-busted,,http://luarocks.org/manifests/teto,,,
+bit32,,,,lua5_1,lblasc
+busted,,,,,
 cjson,lua-cjson,,,,
-coxpcall,,https://luarocks.org/manifests/hisham,1.17.0-1,,
+compat53,,,,,vcunat
+coxpcall,,,1.17.0-1,,
+cqueues,,,,,vcunat
+cyrussasl,,,,,vcunat
 digestif,,http://luarocks.org/dev,,lua5_3,
 dkjson,,,,,
 fifo,,,,,
@@ -18,6 +22,7 @@ lpeg_patterns,,,,,
 lpeglabel,,,,,
 lpty,,,,,
 lrexlib-gnu,,,,,
+lrexlib-pcre,,,,,vyp
 lrexlib-posix,,,,,
 ltermbox,,,,,
 lua-cmsgpack,,,,,
@@ -27,18 +32,29 @@ lua-messagepack,,,,,
 lua-term,,,,,
 lua-toml,,,,,
 lua-zlib,,,,,koral
-lua_cliargs,,,3.0-1,,
+lua_cliargs,,,,,
 luabitop,,,,,
 luacheck,,,,,
+luadbi,,,,,
+luadbi-mysql,,,,,
+luadbi-postgresql,,,,,
+luadbi-sqlite3,,,,,
 luaevent,,,,,
+luaexpat,,,,,flosse
 luaffi,,http://luarocks.org/dev,,,
+luafilesystem,,,1.7.0-2,,flosse vcunat
+luaossl,,,,lua5_1,vcunat
 luaposix,,,,,vyp lblasc
+luasec,,,,,flosse
+luasocket,,,,,
+luasql-sqlite3,,,,,vyp
+luassert,,,,,
 luasystem,,,,,
 luazip,,,,,
 luuid,,,,,
 luv,,,,,
 markdown,,,,,
-mediator_lua,,http://luarocks.org/manifests/teto,,,
+mediator_lua,,,,,
 mpack,,,,,
 nvim-client,,,,,
 penlight,,,,,
@@ -46,3 +62,4 @@ rapidjson,,,,,
 say,,,,,
 std__debug,std._debug,,,,
 std_normalize,std.normalize,,,,
+stdlib,,,,,vyp
