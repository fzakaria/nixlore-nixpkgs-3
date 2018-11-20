From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 14:26:58 +0000
Message-ID: <50835.c440291629@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440291629
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=0a7ad4d8-22d8-4ebc-9793-ed5ab9d36a72)

Attempted: blsd, go_1_11

Partial log (click to expand)
```
        /nix/store/gv7l3qla52i60n4mmnz5g79b3ni40dhl-go-1.11/share/go/test/locklinear.go:134 +0x79
exit status 2

FAIL    locklinear.go   7.860s
2018/11/20 14:28:02 Failed: exit status 1
2018/11/20 14:28:19 FAILED
builder for '/nix/store/kkaa8iv0x11j2p2jb0nf0x5qi2jn86mf-go-1.11.drv' failed with exit code 1
cannot build derivation '/nix/store/021j0l4lpxc5pdpjbcv2n44vkmagdhc5-govers-20150109-3b5f175.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dknighbpwyqw64w1gz2bda873k3h40qx-blsd-2017-07-27.drv': 2 dependencies couldn't be built
error: build of '/nix/store/dknighbpwyqw64w1gz2bda873k3h40qx-blsd-2017-07-27.drv', '/nix/store/kkaa8iv0x11j2p2jb0nf0x5qi2jn86mf-go-1.11.drv' failed
```
