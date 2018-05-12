From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.plover.dev: 4.0.0.dev6 -> 4.0.0.dev8
Date: Sat, 12 May 2018 22:06:19 +0000
Message-ID: <40345.c388586612@nixpkgs.nixlore.dev>
In-Reply-To: <40345@nixpkgs.nixlore.dev>
References: <40345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40345#issuecomment-388586612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40345&attempt_id=e23f8770-4fa4-45e9-8a94-d6aca17a2ba6)

Attempted: plover.dev

Partial log (click to expand)
```
copying path '/nix/store/c4hng4j8z4vsyl60d2b3f1prz1mh0k3n-qtwebengine-5.10.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/rmclz730l5gxwkpk1kj5yfq71lyyl5k1-qtwebkit-5.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/mgkzjx5p72pjspsrq6adr0f4zjf76kfd-qtlocation-5.10.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7mx3gn4vh93r798fcd295djnbmxh69d1-qtwebengine-5.10.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/crr43zm553bba5nim8rk46yafhiawvz5-python3.6-PyQt-5.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rna16248arhn4jy2kkjr39ccim37zsmm-qtwebkit-5.9.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/aqb33q08a7a03jv2yz9gi7s8z0jx2vpl-python3.6-PyQt-5.10.1-dev' from 'https://cache.nixos.org'...
building of '/nix/store/kb078zvkdqg1jca32x9ksgnqrrl76bg3-python3.6-pyserial-3.4.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/npwdd8dnhbzdikk3j0nicvzf4i65hsbr-python3.6-plover-4.0.0.dev8.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/npwdd8dnhbzdikk3j0nicvzf4i65hsbr-python3.6-plover-4.0.0.dev8.drv' failed
```
