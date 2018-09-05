From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thinc: fix darwin build
Date: Wed, 05 Sep 2018 14:16:32 +0000
Message-ID: <46092.c418747248@nixpkgs.nixlore.dev>
In-Reply-To: <46092@nixpkgs.nixlore.dev>
References: <46092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46092#issuecomment-418747248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46092&attempt_id=22f0f386-d284-4a77-8aa8-4710cf5e859b)

Attempted: python36Packages.spacy, python27Packages.spacy

Partial log (click to expand)
```
copying path '/nix/store/kh44p1x4z8cwwhav29csrdig0jskzndr-python3.6-webencodings-0.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1bs6dqd8393fc6gy13w9zdm4s2vx1r4w-python3.6-cryptography-2.3.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/3hqfvm2s3lmai5gw27lxpm02zi0m0xg1-python3.6-html5lib-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/834v3x9lz1vbrrlnxbdpnyrmxqraj15d-python3.6-pyOpenSSL-18.0.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/wphh2s31x39mqhb7188zyjv7sp08l5xn-python3.6-urllib3-1.23' from 'https://cache.nixos.org'...
copying path '/nix/store/byn3cjaz1cqifnq27xwvcr58njznnw8v-python3.6-requests-2.19.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ky65g67gk2c8qzhiragrl3zldzdl3mqp-python3.6-ftfy-4.4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/d9c148kzzvh5r9vshdysmymdhdmdmbx4-python3.6-spacy-2.0.12' from 'https://cache.nixos.org'...
/nix/store/d9c148kzzvh5r9vshdysmymdhdmdmbx4-python3.6-spacy-2.0.12
/nix/store/cdpa7gjg6pxl5d0x3hvnr38j2l2182f7-python2.7-spacy-2.0.12
```
