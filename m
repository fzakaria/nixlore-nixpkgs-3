From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin: fix compatibility with poppler 0.62
Date: Fri, 23 Feb 2018 08:40:15 +0000
Message-ID: <35370.c367945142@nixpkgs.nixlore.dev>
In-Reply-To: <35370@nixpkgs.nixlore.dev>
References: <35370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35370#issuecomment-367945142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35370&attempt_id=b8e774c2-c5f9-40ec-9aa1-833d36f3257a)

Partial log (click to expand)
```
           ^
1 error generated.
[3/114] Building CXX object CMakeFiles/poppler.dir/goo/GooList.cc.o
[4/114] Building CXX object CMakeFiles/poppler.dir/goo/GooTimer.cc.o
[5/114] Building CXX object CMakeFiles/poppler.dir/goo/gfile.cc.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/kzxi259d98yx05bvda0gydqv3sn4gwn1-poppler-min-0.62.0.drv' failed with exit code 1
cannot build derivation '/nix/store/mbqlk4vswhiymdhjcmn58s30r3clgxhv-texlive-bin-2017.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hk25y6r9ncg08b7avbn9zyxwzywd8x4b-texlive-combined-basic-2017.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hk25y6r9ncg08b7avbn9zyxwzywd8x4b-texlive-combined-basic-2017.drv' failed
```
