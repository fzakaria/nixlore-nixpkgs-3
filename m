From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_weechat-matrix-bridge:_fails_to_load_with_=E2=80=9Cundefine?= =?utf-8?q?d_symbol:_lua=5Fobjlen=E2=80=9D?=
Date: Tue, 20 Aug 2019 21:22:29 +0000
Message-ID: <65271.c523200184@nixpkgs.nixlore.dev>
In-Reply-To: <65271@nixpkgs.nixlore.dev>
References: <65271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65271#issuecomment-523200184
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I’m not sure what the suggestion was :-) If `lua_objlen` was removed, that would explain the error I got (`lib/cjson.so: undefined symbol: lua_objlen`), wouldn’t it? It seems like maybe the code in the plugin is just incompatible with the version of Lua that WeeChat is being built against in the latest Nixpkgs master.
