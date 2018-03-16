From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update R and its packages
Date: Fri, 16 Mar 2018 16:33:20 +0000
Message-ID: <37180.c373770264@nixpkgs.nixlore.dev>
In-Reply-To: <37180@nixpkgs.nixlore.dev>
References: <37180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37180#issuecomment-373770264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37180&attempt_id=fdf9680c-d222-4e17-ad2d-5a1c5614f0d6)

Attempted: R

Partial log (click to expand)
```
               ^
5 warnings generated.
[11/114] Building CXX object CMakeFiles/poppler.dir/goo/GooString.cc.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/75lvafszdpp87fvwd1sxqp4s9hfmi54q-poppler-min-0.62.0.drv' failed with exit code 1
cannot build derivation '/nix/store/7aqk68255hywd76q4sv1vd1zsadank5h-texlive-bin-2017.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1x3nmiy90f88s511yy0alk9dds51v0ar-texlive-core-big.bin-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fysl8vxdl5mrcv0nznjyfz0cy7rxgx04-texlive-combined-2017.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f08n2wqxhc7a2sxszfwcdwi35hzmn4cz-R-3.4.4.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/f08n2wqxhc7a2sxszfwcdwi35hzmn4cz-R-3.4.4.drv' failed
```
