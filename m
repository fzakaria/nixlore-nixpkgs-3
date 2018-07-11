From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: 2.2.1 -> 2.3.0
Date: Wed, 11 Jul 2018 09:26:41 +0000
Message-ID: <43329.c404105006@nixpkgs.nixlore.dev>
In-Reply-To: <43329@nixpkgs.nixlore.dev>
References: <43329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43329#issuecomment-404105006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43329&attempt_id=f1ae3c0c-b90f-4916-b578-2f584785a52a)

Attempted: weechat-matrix-bridge

Partial log (click to expand)
```
      ...
  "_lua_typename", referenced from:
      _json_append_data in lua_cjson.o
      _json_append_number in lua_cjson.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:99: cjson.so] Error 1
builder for '/nix/store/71n0i3g4bnrnchq2rdisy5858vyffrvh-lua5.2-cjson-2.1.0.drv' failed with exit code 2
cannot build derivation '/nix/store/pdws7py2w15nkxmdg2xv15vd6cwzafgb-weechat-matrix-bridge-2018-01-10.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pdws7py2w15nkxmdg2xv15vd6cwzafgb-weechat-matrix-bridge-2018-01-10.drv' failed
```
