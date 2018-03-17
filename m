From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] otter-browser: 0.9.94 -> 0.9.96
Date: Sat, 17 Mar 2018 09:35:39 +0000
Message-ID: <37239.c373907176@nixpkgs.nixlore.dev>
In-Reply-To: <37239@nixpkgs.nixlore.dev>
References: <37239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37239#issuecomment-373907176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37239&attempt_id=c1ed9b97-94a8-4eb4-b594-a16f85eefbe7)

Attempted: otter-browser

Partial log (click to expand)
```
make[3]: Leaving directory '/build/nss-3.35/nss/lib/freebl'
make[2]: *** [Makefile:627: libs] Error 2
make[2]: Leaving directory '/build/nss-3.35/nss/lib/freebl'
make[1]: *** [../coreconf/rules.mk:101: libs] Error 2
make[1]: Leaving directory '/build/nss-3.35/nss/lib'
make: *** [coreconf/rules.mk:101: libs] Error 2
builder for '/nix/store/7bnw7sxnrj8qz7p214d9j1rlf4bl0wf5-nss-3.35.drv' failed with exit code 2
cannot build derivation '/nix/store/r6jbbc75h5g9gv7xdxfpw80zf6rprr5z-qtwebengine-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n3yyh0xnzyrp8m9mxm0h4zjdri52p9al-otter-browser-0.9.96.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/n3yyh0xnzyrp8m9mxm0h4zjdri52p9al-otter-browser-0.9.96.drv' failed
```
