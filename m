From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_weechat-matrix-bridge:_fails_to_load_with_=E2=80=9Cundefine?= =?utf-8?q?d_symbol:_lua=5Fobjlen=E2=80=9D?=
Date: Sun, 18 Aug 2019 09:45:07 +0000
Message-ID: <65271.c522306934@nixpkgs.nixlore.dev>
In-Reply-To: <65271@nixpkgs.nixlore.dev>
References: <65271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65271#issuecomment-522306934
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lua_objlen`: are you sure you got lua versions right in there?  [5.2 language changelog](https://www.lua.org/manual/5.2/manual.html#8.3):
>  Function lua_objlen was renamed lua_rawlen.
