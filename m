From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Wed, 21 Mar 2018 08:07:28 +0000
Message-ID: <37316.c374859542@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-374859542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=bfe37858-f971-46b6-9a95-2311fd88b87e)

Attempted: qutebrowser

Partial log (click to expand)
```
[4545/17378] CXX obj/third_party/icu/bundled_icui18n/nfrs.o
[4546/17378] CXX obj/third_party/icu/bundled_icuuc/ucnv_set.o
[4547/17378] CXX obj/third_party/WebKit/Source/platform/wtf/wtf/TextEncodingRegistry.o
[4548/17378] CXX obj/third_party/icu/bundled_icuuc/wintz.o
[4549/17378] CXX obj/device/geolocation/public/interfaces/interfaces_blink/geolocation.mojom-blink.o
[4550/17378] CXX obj/third_party/icu/bundled_icuuc/utrie2.o
building of '/nix/store/irmwj8p8xq4j11jwqjw0xvsdgv6hxhwp-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/zj2h89iwzl5ic1jzwy2qpgflz6902q7b-python3.6-PyQt-5.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qqc9k22480ir2fz5z2jfw5lafr36ccq2-qutebrowser-1.2.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/qqc9k22480ir2fz5z2jfw5lafr36ccq2-qutebrowser-1.2.0.drv' failed
```
