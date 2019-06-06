From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] luarocks-packages.csv: track maintainers in column
Date: Thu, 06 Jun 2019 03:20:59 +0000
Message-ID: <62751.patch.9a3f13f95f62@nixpkgs.nixlore.dev>
In-Reply-To: <62751@nixpkgs.nixlore.dev>
References: <62751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62751/commits/9a3f13f95f62dd711227a7d40a236271fe2e3458
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

luarocks-nix doesn't use yet but it will in next update.
---
 maintainers/scripts/luarocks-packages.csv | 94 +++++++++++------------
 1 file changed, 47 insertions(+), 47 deletions(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index ccd45462f9cb..02966703f449 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -1,47 +1,47 @@
-# nix name, luarocks name, server, version,luaversion
-ansicolors,,,,
-argparse,,,,
-basexx,,,,
-binaryheap,,,,
-digestif,,http://luarocks.org/dev,,lua5_3
-dkjson,,,,
-fifo,,,,
-http,,,,
-inspect,,,,
-ldoc,,,,
-lgi,,,,
-lpeg_patterns,,,,
-lpeglabel,,,,
-lpty,,,,
-lrexlib-gnu,,,,
-lrexlib-posix,,,,
-ltermbox,,,,
-cjson,lua-cjson,,,
-lua-cmsgpack,,,,
-lua_cliargs,,,,
-lua-iconv,,,,
-lua-lsp,,http://luarocks.org/dev,,
-lua-messagepack,,,,
-lua-term,,,,
-lua-toml,,,,
-lua-zlib,,,,
-luabitop,,,,
-luaevent,,,,
-luacheck,,,,
-luaffi,,http://luarocks.org/dev,,
-luazip,,,,
-luuid,,,,
-markdown,,,,
-penlight,,,,
-rapidjson,,,,
-say,,,,
-std__debug,std._debug,,,
-std_normalize,std.normalize,,,
-luv,,,,
-luasystem,,,,
-mediator_lua,,http://luarocks.org/manifests/teto,,
-mpack,,http://luarocks.org/manifests/teto,,
-nvim-client,,,,
-busted,,http://luarocks.org/manifests/teto,,
-luassert,,,,
-coxpcall,,https://luarocks.org/manifests/hisham,1.17.0-1,
+# nix name, luarocks name, server, version,luaversion,maintainers
+ansicolors,,,,,
+argparse,,,,,
+basexx,,,,,
+binaryheap,,,,,vcunat
+digestif,,http://luarocks.org/dev,,lua5_3,
+dkjson,,,,,
+fifo,,,,,
+http,,,,,
+inspect,,,,,
+ldoc,,,,,
+lgi,,,,,
+lpeg_patterns,,,,,
+lpeglabel,,,,,
+lpty,,,,,
+lrexlib-gnu,,,,,
+lrexlib-posix,,,,,
+ltermbox,,,,,
+cjson,lua-cjson,,,,
+lua-cmsgpack,,,,,
+lua_cliargs,,,,,
+lua-iconv,,,,,
+lua-lsp,,http://luarocks.org/dev,,,
+lua-messagepack,,,,,
+lua-term,,,,,
+lua-toml,,,,,
+lua-zlib,,,,,koral
+luabitop,,,,,
+luaevent,,,,,
+luacheck,,,,,
+luaffi,,http://luarocks.org/dev,,,
+luazip,,,,,
+luuid,,,,,
+markdown,,,,,
+penlight,,,,,
+rapidjson,,,,,
+say,,,,,
+std__debug,std._debug,,,,
+std_normalize,std.normalize,,,,
+luv,,,,,
+luasystem,,,,,
+mediator_lua,,http://luarocks.org/manifests/teto,,,
+mpack,,http://luarocks.org/manifests/teto,,,
+nvim-client,,,,,
+busted,,http://luarocks.org/manifests/teto,,,
+luassert,,,,,
+coxpcall,,https://luarocks.org/manifests/hisham,1.17.0-1,,
