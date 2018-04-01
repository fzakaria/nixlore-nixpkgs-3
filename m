From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeyboard_config: 2.22 -> 2.23.1
Date: Sun, 01 Apr 2018 04:39:32 +0000
Message-ID: <37578.c377743387@nixpkgs.nixlore.dev>
In-Reply-To: <37578@nixpkgs.nixlore.dev>
References: <37578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37578#issuecomment-377743387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37578&attempt_id=2dd8ad4e-6c07-42da-a509-d8b3cc1e7300)

Attempted: xkeyboard_config

Partial log (click to expand)
```
cannot build derivation '/nix/store/7mq5vk1ch577wx2vghdzjgrhccba0046-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jq1y49miypgx1ag7srsa4svg7y7q94ca-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/qx40cw37jy1a0xmpl6vlxrxj11b4zm0m-python-2.7.14.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/idri609cxqipjp05vcqzbasdajcqj00b-libxml2-2.9.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/d5yjgsb6d1wm3v8dq6nadavj9nmgm9pz-xcb-proto-1.12.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/im7wz744yhnl3cr4al81f2vl1avz68fa-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/nz4xs1ds279nmc2w4j1xi5g2ciiswbr4-libxcb-1.12.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/5sj1wi7ldanim0qwzvhmrlb7mgqakd31-libX11-1.6.5.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/0da6hvdvbg8h0f2xxcx9ysgmcgfk6jg5-xkeyboard-config-2.23.1.drv': 7 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0da6hvdvbg8h0f2xxcx9ysgmcgfk6jg5-xkeyboard-config-2.23.1.drv' failed
```
