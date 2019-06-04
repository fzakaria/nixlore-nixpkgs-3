From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] luarocks-packages.csv: Support luaversion
Date: Tue, 04 Jun 2019 10:22:03 +0000
Message-ID: <62654.patch.6736cc3e3a93@nixpkgs.nixlore.dev>
In-Reply-To: <62654@nixpkgs.nixlore.dev>
References: <62654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62654/commits/6736cc3e3a9337ec86badb2610751a09fc3f2e4d
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened with libreoffice calc which added the different commas
---
 maintainers/scripts/luarocks-packages.csv | 82 +++++++++++------------
 1 file changed, 41 insertions(+), 41 deletions(-)

diff --git a/maintainers/scripts/luarocks-packages.csv b/maintainers/scripts/luarocks-packages.csv
index a7989c74b21a..08413cf2f0d2 100644
--- a/maintainers/scripts/luarocks-packages.csv
+++ b/maintainers/scripts/luarocks-packages.csv
@@ -1,41 +1,41 @@
-# nix name, luarocks name, server, version/additionnal args
-ansicolors,
-argparse,
-basexx,
-binaryheap,
-dkjson
-fifo
-http
-inspect
-ldoc
-lgi
-lpeg_patterns
-lpty
-lrexlib-gnu,
-lrexlib-posix,
-ltermbox,
-lua-cmsgpack,
-lua_cliargs,
-lua-iconv,
-lua-messagepack,
-lua-term,
-lua-toml,
-luabitop,
-luaevent,
-luacheck
-luaffi,,http://luarocks.org/dev,
-luuid,
-markdown,
-penlight,
-rapidjson,
-say,
-std__debug,std._debug,
-std_normalize,std.normalize,
-luv,
-luasystem,
-mediator_lua,,http://luarocks.org/manifests/teto
-mpack,,http://luarocks.org/manifests/teto
-nvim-client,,http://luarocks.org/manifests/teto
-busted,,http://luarocks.org/manifests/teto
-luassert,,http://luarocks.org/manifests/teto
-coxpcall,,https://luarocks.org/manifests/hisham,1.17.0-1
+# nix name, luarocks name, server, version,luaversion
+ansicolors,,,,
+argparse,,,,
+basexx,,,,
+binaryheap,,,,
+dkjson,,,,
+fifo,,,,
+http,,,,
+inspect,,,,
+ldoc,,,,
+lgi,,,,
+lpeg_patterns,,,,
+lpty,,,,
+lrexlib-gnu,,,,
+lrexlib-posix,,,,
+ltermbox,,,,
+lua-cmsgpack,,,,
+lua_cliargs,,,,
+lua-iconv,,,,
+lua-messagepack,,,,
+lua-term,,,,
+lua-toml,,,,
+luabitop,,,,
+luaevent,,,,
+luacheck,,,,
+luaffi,,http://luarocks.org/dev,,
+luuid,,,,
+markdown,,,,
+penlight,,,,
+rapidjson,,,,
+say,,,,
+std__debug,std._debug,,,
+std_normalize,std.normalize,,,
+luv,,,,
+luasystem,,,,
+mediator_lua,,http://luarocks.org/manifests/teto,,
+mpack,,http://luarocks.org/manifests/teto,,
+nvim-client,,http://luarocks.org/manifests/teto,,
+busted,,http://luarocks.org/manifests/teto,,
+luassert,,http://luarocks.org/manifests/teto,,
+coxpcall,,https://luarocks.org/manifests/hisham,1.17.0-1,
