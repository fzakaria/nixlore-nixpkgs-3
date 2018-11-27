From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 7.2.11 -> 7.2.12, 7.1.23 -> 7.1.24 (CVE-2018-17082)
Date: Tue, 27 Nov 2018 02:57:13 +0000
Message-ID: <51091.c441879971@nixpkgs.nixlore.dev>
In-Reply-To: <51091@nixpkgs.nixlore.dev>
References: <51091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51091#issuecomment-441879971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51091&attempt_id=039bf30d-d9e3-44da-bdcd-6138cebf0543)

Attempted: php71, php72

Partial log (click to expand)
```
cannot build derivation '/nix/store/v3v8s83lzl7hhi7jnik0pb0m6wxmz2cn-curl-7.62.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/9pd79cinzcnm3fzs7z91hibrcz92hqqk-cyrus-sasl-2.1.26.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/xq8lhf4h6n2bkfb773bypdcc5pd4qy5c-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/aa2wasr59ahhza48rnvjng6l0f7dxjk8-openldap-2.4.46.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/aizap6m21jibp7qv3c04h0826x9gpz7x-python-2.7.15.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vr2674gsqv0j5fjwaiiw24fjmhfy4wgh-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mi8zpbgj62j1zd718yry58jsrhclzsz9-postgresql-9.6.10.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/p9rkv43hyx8xzbw09cgfp0xfw4rfms6i-php-7.1.24.drv': 19 dependencies couldn't be built
cannot build derivation '/nix/store/7nn9w62zpp7rmwsgfay7hfxlzj34pb1a-php-7.2.12.drv': 21 dependencies couldn't be built
error: build of '/nix/store/7nn9w62zpp7rmwsgfay7hfxlzj34pb1a-php-7.2.12.drv', '/nix/store/p9rkv43hyx8xzbw09cgfp0xfw4rfms6i-php-7.1.24.drv' failed
```
