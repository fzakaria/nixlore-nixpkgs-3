From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qjackctl: 0.4.5 -> 0.5.0
Date: Tue, 19 Dec 2017 17:11:45 +0000
Message-ID: <32834.r84522902@nixpkgs.nixlore.dev>
In-Reply-To: <32834@nixpkgs.nixlore.dev>
References: <32834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32834#pullrequestreview-84522902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
copying path '/nix/store/rijx6zg21cpncf6l61anv2bqaz0lnhba-fontconfig-2.12.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4h48vpf490sqzhhswdxx5fi6y7hm0hni-pcre2-10.23-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/kcmw2wfnvk2phy74h292z3vpsgqdisdx-alsa-lib-1.1.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/0wp8ncs9kjs4nvy9clag519dlrcf2yd6-libxslt-1.1.29-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/ragfxx95gf0b0s7g57zd4pm0ghh4mc0n-pcre2-10.23-dev' from 'https://cache.nixos.org'...
acquiring/releasing lock: Resource deadlock avoided
copying path '/nix/store/b48dl7aaasvdx0nqv6kwvghmhahvrrv8-readline-6.3p08' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/c5r80w3jfk5rxzpfnvxcaj89qvimj84y-qjackctl-0.5.0.tar.gz.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ly359ikskxjxm39zb9rv9gkm5n0iqfsb-qjackctl-0.5.0.drv': 7 dependencies couldn't be built
error: build of '/nix/store/ly359ikskxjxm39zb9rv9gkm5n0iqfsb-qjackctl-0.5.0.drv' failed
```
