From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.3 -> 2.17.0
Date: Mon, 02 Apr 2018 22:30:22 +0000
Message-ID: <38354.c378066908@nixpkgs.nixlore.dev>
In-Reply-To: <38354@nixpkgs.nixlore.dev>
References: <38354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38354#issuecomment-378066908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38354&attempt_id=fdc6db49-b14b-4b29-bec2-9671e6a6ac1e)

Attempted: git

Partial log (click to expand)
```
building of '/nix/store/jq1y49miypgx1ag7srsa4svg7y7q94ca-configd-osx-10.8.5.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/qx40cw37jy1a0xmpl6vlxrxj11b4zm0m-python-2.7.14.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rs47jzky7lhfirnhh2cm9fdn9rfb3ij7-asciidoc-8.6.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/idri609cxqipjp05vcqzbasdajcqj00b-libxml2-2.9.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/im7wz744yhnl3cr4al81f2vl1avz68fa-libxslt-1.1.32.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jy2jv3vacir2fr7r4l2yv867sx4ydgww-xmlto-0.0.28.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rjss0iiag7hfmgy6y42dl4j8b0ffq5y1-opensp-1.5.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pr58agymkjrvq03ds5siifp2qx29g685-docbook2X-0.8.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/75fbf3a7vvfwkh40cv68wm3i7z706xnp-git-2.17.0.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/75fbf3a7vvfwkh40cv68wm3i7z706xnp-git-2.17.0.drv' failed
```
