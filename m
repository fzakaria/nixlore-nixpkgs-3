From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leo-editor: 5.5 -> 5.6
Date: Sun, 18 Feb 2018 22:56:58 +0000
Message-ID: <35152.c366555907@nixpkgs.nixlore.dev>
In-Reply-To: <35152@nixpkgs.nixlore.dev>
References: <35152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35152#issuecomment-366555907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35152&attempt_id=d4c088a5-f6d7-434e-99a6-39ba17cc2eab)

Partial log (click to expand)
```
cannot build derivation '/nix/store/26zh0jcwmlri40z4d8yr86j7fwk73yng-qtmultimedia-5.6.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/byzyx1831506l64fkmsxlvnqlg1wzpi1-qtquickcontrols-5.6.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r79gy18cwa5yzm8gnz2w2vaxx39i0a04-qtsensors-5.6.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qn4jlrk6xpk01wbfm09ghs5l5kgv52zq-qtwebchannel-5.6.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/z7n3pgvk15r9xln0an3rgyr6ad35h6ql-qtlocation-5.6.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/99bh30przcygzjmh9n2akd3w2bx6zc1d-qtwebengine-5.6.3.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/w2f3q3ml5ag0gdyc8pmnkhbzvr0xbcc5-qtwebkit-5.6.3.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/gnfrmb5f4wj1wfwbhf8h9b4ixha22m5p-python3.6-PyQt-5.10.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6pv0hlyrdj6bbv8kzmf97fjqjlvh70ff-leo-editor-5.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6pv0hlyrdj6bbv8kzmf97fjqjlvh70ff-leo-editor-5.6.drv' failed
```
