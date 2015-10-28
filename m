From: "zeroware" <zeroware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install make on darwin 10.11
Date: Wed, 28 Oct 2015 11:28:13 +0000
Message-ID: <10665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10665
X-GitHub-Login: zeroware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to install "make" on OSX 10.11 and i'm getting the "install XCode" popup window. When I select "not now" I get the message  : 

```
installing ‘make-1.0’
these derivations will be built:
  /nix/store/3qpj4n9fivwgff8nx5si2ydsqp1dhvi1-make-1.0.drv
building path(s) ‘/nix/store/sdx1b3lzjynrh16n1r32q49f6rc9mnk3-make-1.0’
unpacking sources
unpacking source archive /nix/store/5mp18dzcswfca57b11m3yj52nmzs53bh-gnustep-make-2.6.6.tar.gz
source root is gnustep-make-2.6.6
patching sources
configuring
configure flags: --prefix=/nix/store/sdx1b3lzjynrh16n1r32q49f6rc9mnk3-make-1.0
checking for gcc... clang
checking for C compiler default output file name...
configure: error: C compiler cannot create executables
See `config.log' for more details.
builder for ‘/nix/store/3qpj4n9fivwgff8nx5si2ydsqp1dhvi1-make-1.0.drv’ failed with exit code 77
error: build of ‘/nix/store/3qpj4n9fivwgff8nx5si2ydsqp1dhvi1-make-1.0.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10665
