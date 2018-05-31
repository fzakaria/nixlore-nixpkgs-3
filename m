From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.0.4 -> 3.0.5
Date: Thu, 31 May 2018 07:22:22 +0000
Message-ID: <41302.c393434503@nixpkgs.nixlore.dev>
In-Reply-To: <41302@nixpkgs.nixlore.dev>
References: <41302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41302#issuecomment-393434503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41302&attempt_id=ab5c49b5-552a-4dfc-b5b3-3ea408178b84)

Attempted: bison

Partial log (click to expand)
```
cannot build derivation '/nix/store/wz0n939bf5289xk5489vagd2nbk41d59-libev-4.24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/v5zg82d5pcl0im5j1pfv515nqadpsdgd-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/9538yvi2rnkj788g504b7p3qibzqgrz4-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ly33rzikq0ryi31l43alp5mjyvcd938w-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4cqyz7l6r9d5cyxkgjh787jwknrxz96p-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/c8r9rz4j7slxgmlyl7fckywriwwyy4gy-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/zxfs3b340s0j7cb1h1hkxs4qiyiq667b-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/abxdxc7fwvjpy5c21f7j1s24vi3is2l8-bison-3.0.5.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/z9fxaqd44rhmcfcrq16dn1na0h9pmim0-bison-3.0.5.drv': 5 dependencies couldn't be built
error: build of '/nix/store/z9fxaqd44rhmcfcrq16dn1na0h9pmim0-bison-3.0.5.drv' failed
```
