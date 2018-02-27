From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] Python: last major updates package set
Date: Tue, 27 Feb 2018 10:09:46 +0000
Message-ID: <35680.c368818015@nixpkgs.nixlore.dev>
In-Reply-To: <35680@nixpkgs.nixlore.dev>
References: <35680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35680#issuecomment-368818015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35680&attempt_id=63e64726-04a0-4599-862d-2723d10b6dac)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/9zlmz67hvghnqc7g6awba78ywiq302ar-python3.6-aiohttp-2.3.10.drv’: 16 dependencies couldn't be built
cannot build derivation ‘/nix/store/14g5ms9i537lryphmds27fi4zcimam2z-python3.6-pyOpenSSL-17.5.0.drv’: 15 dependencies couldn't be built
cannot build derivation ‘/nix/store/x0cbyn0kfxinmzigfzq7wvzcm9f2k2mf-python3.6-aiohttp-cors-0.6.0.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/yl0zql04bfwwws98s4gkwagyvbs7sd5r-python3.6-pytest-aiohttp-0.3.0.drv’: 9 dependencies couldn't be built
cannot build derivation ‘/nix/store/c0y581wdxvn03c3ff694pkilbi4917dh-python3.6-urllib3-1.22.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/bhsdzb33nqbqq031d88faxsh95p1mghl-python3.6-requests-2.18.4.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/kpsn3vahk2nki8qs2lxr6d9b8r4mdd18-python3.6-astral-1.5.drv’: 10 dependencies couldn't be built
cannot build derivation ‘/nix/store/i1pyx0sz0lvpv7ibj5rw2s20pcayhi91-python3.6-requests-mock-1.3.0.drv’: 13 dependencies couldn't be built
cannot build derivation ‘/nix/store/yh9dd70pzw69dvmz682ywvkdbggxb7cm-homeassistant-0.63.3.drv’: 29 dependencies couldn't be built
error: build of ‘/nix/store/201gd68v8m1wz1brxkb6h9flrd5kaq9k-yq-2.4.1.drv’, ‘/nix/store/k6v2ql9l21dl51ny31ii78qhpbyn3dbj-python-2.7.14.drv’, ‘/nix/store/qy0jp3iy4cqrzw1dz7y287drzlf15a3a-python2.7-awscli-1.14.47.drv’, ‘/nix/store/yh9dd70pzw69dvmz682ywvkdbggxb7cm-homeassistant-0.63.3.drv’ failed
```
