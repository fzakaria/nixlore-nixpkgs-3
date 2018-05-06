From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Sun, 06 May 2018 19:52:43 +0000
Message-ID: <40040.c386908375@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#issuecomment-386908375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40040&attempt_id=07860119-acc8-412a-afeb-f210e927bedf)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
cannot build derivation '/nix/store/rvk6yh0kyrrs66k0kcpk2icl277cp2ha-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4srnildb84qkgs47567mfravi3fv4c9w-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/md6v1brvqkp3q41bzz0mgbdz5fapdnyp-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8nwz1lpzf7fb97y5ia9m19d7dkbgw0k1-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/2l8aalbck3qc36v4r9f1yfrpq63y6n02-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/k8wdn0sl1krzvhv9f5qx67f046nm0hnl-curl-7.59.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/x1zalfc66giih8f1krkxm8sgnms153wn-config.guess?id=b75cdc942a6172f63b34faf642b8c797239f6776.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ncaci8cqaz42jykrvx9b2p2qzsj7lpb6-config.sub?id=b75cdc942a6172f63b34faf642b8c797239f6776.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/sxqib4pcamxdz4i4afkmp9y1gcmgn4jg-gnu-config-2016-12-31.drv': 4 dependencies couldn't be built
error: build of '/nix/store/782calp2wbdyrq2hqg5yv9xq92zkvaqn-binutils-wrapper-2.30.drv', '/nix/store/sxqib4pcamxdz4i4afkmp9y1gcmgn4jg-gnu-config-2016-12-31.drv' failed
```
