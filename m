From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add an additional dependency for home-assistant
Date: Tue, 05 Jun 2018 07:25:04 +0000
Message-ID: <41328.c394608753@nixpkgs.nixlore.dev>
In-Reply-To: <41328@nixpkgs.nixlore.dev>
References: <41328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41328#issuecomment-394608753
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41328&attempt_id=6197aa91-ba18-4174-8482-9903232921d5)

Attempted: home-assistant, python36Packages.voluptuous-serialize

Partial log (click to expand)
```
copying path '/nix/store/m9im1nikgxhlrk8r1g6wi8mckfxgdbvd-python3.6-aiohttp-cors-0.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9m0qfkv3nimwh0xk5db7iffh8npqip0h-python3.6-cffi-1.11.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/bfgkdsm00jilz3ql28x3pv3af5l0m321-python3.6-cryptography-2.2.2-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/7rclm08dlbnk0a2lcc6av1dyjjc2f0pi-python3.6-pyOpenSSL-17.5.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zchnwj07h9qmdnzvcx1fljz3dd2mvl9k-python3.6-urllib3-1.22' from 'https://cache.nixos.org'...
copying path '/nix/store/pryv8bpp2snyjn83fc1rmixsn3xmqjcm-python3.6-requests-2.18.4-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/icl1izf00jai7c396ljv5rzccgqmpk07-python3.6-astral-1.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/f9428bliihy1q3lcv3j9fix6r6li8ny0-homeassistant-0.69.1' from 'https://cache.nixos.org'...
/nix/store/f9428bliihy1q3lcv3j9fix6r6li8ny0-homeassistant-0.69.1
/nix/store/1dy7j2anaxdnj9mcjahlvvpqcpd2js1p-python3.6-voluptuous-serialize-2018-03-10
```
