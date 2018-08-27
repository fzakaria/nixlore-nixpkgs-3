From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat-matrix-bridge: 2018-01-10 -> 2018-05-29
Date: Mon, 27 Aug 2018 08:39:20 +0000
Message-ID: <45667.c416157076@nixpkgs.nixlore.dev>
In-Reply-To: <45667@nixpkgs.nixlore.dev>
References: <45667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45667#issuecomment-416157076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45667&attempt_id=4fc5ec0a-79ce-498e-9dab-c5711a6d7936)

Attempted: weechat-matrix-bridge

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/62b1fm5l358il0sfidgxzdfjs14j38s1-lua5.2-cjson-2.1.0
shrinking /nix/store/62b1fm5l358il0sfidgxzdfjs14j38s1-lua5.2-cjson-2.1.0/lib/lua/5.2/cjson.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/62b1fm5l358il0sfidgxzdfjs14j38s1-lua5.2-cjson-2.1.0/lib  /nix/store/62b1fm5l358il0sfidgxzdfjs14j38s1-lua5.2-cjson-2.1.0/bin
patching script interpreter paths in /nix/store/62b1fm5l358il0sfidgxzdfjs14j38s1-lua5.2-cjson-2.1.0
/nix/store/62b1fm5l358il0sfidgxzdfjs14j38s1-lua5.2-cjson-2.1.0/bin/json2lua: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/cl52zwbg35c2y63xpzhrxw548qp27dpj-lua-5.2.3/bin/lua"
/nix/store/62b1fm5l358il0sfidgxzdfjs14j38s1-lua5.2-cjson-2.1.0/bin/lua2json: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/cl52zwbg35c2y63xpzhrxw548qp27dpj-lua-5.2.3/bin/lua"
checking for references to /build in /nix/store/62b1fm5l358il0sfidgxzdfjs14j38s1-lua5.2-cjson-2.1.0...
cannot build derivation '/nix/store/2sd6nyx5xbalc6b8zkqskpzsa59jlk0x-weechat-matrix-bridge-2018-05-29.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2sd6nyx5xbalc6b8zkqskpzsa59jlk0x-weechat-matrix-bridge-2018-05-29.drv' failed
```
