From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imlib2: 1.4.10 -> 1.5.0
Date: Fri, 09 Mar 2018 17:06:33 +0000
Message-ID: <36598.c371876217@nixpkgs.nixlore.dev>
In-Reply-To: <36598@nixpkgs.nixlore.dev>
References: <36598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36598#issuecomment-371876217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36598&attempt_id=7e885e82-de65-4ec0-8b26-d3dcc3c4b791)

Partial log (click to expand)
```
cannot build derivation '/nix/store/dxr7cpl46lha9w50zkkd9mgkm2zqdf1j-xmlto-0.0.28.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/fmaphj53ck5l9y0mp1l1wz6xdf2vriz8-giflib-5.1.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/7bn7cd03s41yagg8sy8ikw6f1vcq0k7v-libX11-1.6.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/bbjd6r31z77wk0m30ifaglwfs8z0xs5f-libXext-1.3.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/im94v28vnip888vjz4imsjk2ka906bi0-libXrender-0.9.10.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/gvzsi4mjvmlhq43l3v82fvsqnn2yy83y-libXt-1.1.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ff3p6fcx6ad3p2f6nfh8pg9q046w82cj-libXft-2.3.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/c22s97i3xwyvly4vr23hwj68vs40xb3j-xlibs-wrapper.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/js4kxdyw5qv4j8rziiwvifya5xrd2w01-imlib2-1.5.0.drv': 8 dependencies couldn't be built
error: build of '/nix/store/js4kxdyw5qv4j8rziiwvifya5xrd2w01-imlib2-1.5.0.drv' failed
```
