From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] Python: last major updates package set
Date: Tue, 27 Feb 2018 09:05:29 +0000
Message-ID: <35680.c368796972@nixpkgs.nixlore.dev>
In-Reply-To: <35680@nixpkgs.nixlore.dev>
References: <35680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35680#issuecomment-368796972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35680&attempt_id=a5e82a37-ea28-4d49-b677-c517bea32688)

Partial log (click to expand)
```
cannot build derivation '/nix/store/j5i0adkzprp4p81pppzxf7z26qm81vlg-jq-1.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/y0z997hx6aq3s83w3mc5rfvl1vnc02fi-python3.6-aiohttp-cors-0.6.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/y94g8n5l43mgngqanyyqn86im7p552qd-python3.6-pytest-aiohttp-0.3.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/04flphyzvhzxs1wmnfczs0jpmik294dy-python3.6-urllib3-1.22.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/d93475525850jm5g28l9gi9kwidbbxry-python3.6-requests-2.18.4.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/gf0fd9mpyv0s8517y4rghigq8zqa9hhb-yq-2.4.1.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/chn35an80vnkhvgav3qgvwhgqndw3qyp-python3.6-astral-1.5.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/hpd1v7pj1nfradk2ydk1x5s8rx7ympdl-python3.6-requests-mock-1.3.0.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/flg31ddlag9j3mnyg4krjlh50pcrv8y3-homeassistant-0.63.3.drv': 29 dependencies couldn't be built
error: build of '/nix/store/flg31ddlag9j3mnyg4krjlh50pcrv8y3-homeassistant-0.63.3.drv', '/nix/store/gf0fd9mpyv0s8517y4rghigq8zqa9hhb-yq-2.4.1.drv', '/nix/store/ki598si2afaxp2517ilisx6664l8d8fq-python-2.7.14.drv', '/nix/store/n3fl3zvczf1ba38rasa09wm3ndpziv51-python2.7-awscli-1.14.47.drv' failed
```
