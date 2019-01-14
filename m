From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat-matrix-bridge: 2018-05-29 -> 2018-11-19
Date: Mon, 14 Jan 2019 21:58:24 +0000
Message-ID: <53196.c454177435@nixpkgs.nixlore.dev>
In-Reply-To: <53196@nixpkgs.nixlore.dev>
References: <53196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53196#issuecomment-454177435
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides encryption that doesn't work, but possibly never did, everything seems ok.
```
lua: unable to execute file "/home/rnhmjoj/.weechat/lua/autoload/olm.lua"
lua: error: error loading module 'ffi' from file '/nix/store/7g8k05a4i001hkyfxl5dav1mr3kd2lma-weechat-matrix-bridge-2018-11-19/lib/ffi.so':
/nix/store/7g8k05a4i001hkyfxl5dav1mr3kd2lma-weechat-matrix-bridge-2018-11-19/lib/ffi.so: undefined symbol: lua_tointeger
matrix: Unable to load olm encryption library. Not enabling encryption. Please see documentation (README.md) for information on how to enable
```
