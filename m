From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zziplib: 0.13.68 -> 0.13.69
Date: Fri, 30 Mar 2018 16:42:07 +0000
Message-ID: <38123.c377566305@nixpkgs.nixlore.dev>
In-Reply-To: <38123@nixpkgs.nixlore.dev>
References: <38123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38123#issuecomment-377566305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38123&attempt_id=d76ed0c6-8a5e-400f-92bd-1cbed14da34b)

Attempted: zziplib

Partial log (click to expand)
```
cannot build derivation '/nix/store/nbb35b7i1ld0zg4drb4xxd2sxs5sm7gq-w3m-0.5.3+git20161120.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/hv0licjzdx3jmdywdjd830vrydqbfgid-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/7mq5vk1ch577wx2vghdzjgrhccba0046-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jq1y49miypgx1ag7srsa4svg7y7q94ca-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/qx40cw37jy1a0xmpl6vlxrxj11b4zm0m-python-2.7.14.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/idri609cxqipjp05vcqzbasdajcqj00b-libxml2-2.9.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/im7wz744yhnl3cr4al81f2vl1avz68fa-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/jy2jv3vacir2fr7r4l2yv867sx4ydgww-xmlto-0.0.28.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/y98wzffsid147wlh83xvaafi8r0522dz-zziplib-0.13.69.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/y98wzffsid147wlh83xvaafi8r0522dz-zziplib-0.13.69.drv' failed
```
