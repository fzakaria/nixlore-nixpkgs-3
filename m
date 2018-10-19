From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: 2.5.2 -> 2.5.3
Date: Fri, 19 Oct 2018 01:57:11 +0000
Message-ID: <48693.c431220206@nixpkgs.nixlore.dev>
In-Reply-To: <48693@nixpkgs.nixlore.dev>
References: <48693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48693#issuecomment-431220206
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48693&attempt_id=322679d4-e486-4834-bcd1-29738efd73b7)

Attempted: ruby

Partial log (click to expand)
```
cannot build derivation '/nix/store/xfssaxzg03z04p23g1czyr4i6bvnik2d-openssl-1.0.2p.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8hc3zbjhqrixwr20c5g2r35bq8ad6ill-automake-1.16.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0782dybi3wk39b41j447mpc2cdfxh9ni-curl-7.61.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9h4xcipbcin3wik4pplnzmpfw4lsyrri-libtool-2.4.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bgyf6f185wzcd026wp688fpdzxa998jq-hook.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/pi86rzlgmmm20336add7lifcrfbgfv49-ruby-2.5.3.tar.gz.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8nz3bz9hdx7a5dp94mysj1rhazi0ghjh-source.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/iz66102p4a4ivk64sy8ld140j8r5z6ng-ruby-2.5.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/01kmc1w03ll791fi9g70r4wvpfcj0jdp-ruby-2.5.3.drv': 6 dependencies couldn't be built
error: build of '/nix/store/01kmc1w03ll791fi9g70r4wvpfcj0jdp-ruby-2.5.3.drv' failed
```
