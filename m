From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Wed, 28 Feb 2018 19:21:25 +0000
Message-ID: <36108.c369352252@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-369352252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36108&attempt_id=824c12c6-e42d-4843-a8aa-bd821c696b01)

Partial log (click to expand)
```
============ 28501 passed, 2 skipped, 1 xfailed in 3087.67 seconds =============
........................................................................ [ 56%]
building of '/nix/store/r40bj6qx2n33a1qpmg89fdcs029798ql-python3.6-cffi-1.11.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/8gq1ksc446has6kygi2zxs5xjdh7s8jd-python3.6-cryptography-2.1.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ys9h122aiq7s4v2x09d1ziis81fyr875-python3.6-pyOpenSSL-17.5.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/khsii21ichk0x1d87471j9rq49wzwpki-python3.6-urllib3-1.22.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/7wycz7909sjchj1575sssdaqisfqy9rd-python3.6-requests-2.18.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3rs8hp0fyfprjhf3q6q8s05k32pnq0jp-python3.6-requests-mock-1.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a87w0pdk553sj3xq3lfs893adcn1gm9i-homeassistant-0.63.3.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/a87w0pdk553sj3xq3lfs893adcn1gm9i-homeassistant-0.63.3.drv' failed
```
