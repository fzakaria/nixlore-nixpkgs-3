From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.aiohttp: 3.0.1 -> 3.0.3
Date: Mon, 26 Feb 2018 20:51:11 +0000
Message-ID: <35671.c368645707@nixpkgs.nixlore.dev>
In-Reply-To: <35671@nixpkgs.nixlore.dev>
References: <35671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35671#issuecomment-368645707
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35671&attempt_id=d11590bd-62ad-4bab-b6bb-21c938f63351)

Partial log (click to expand)
```
tests/test_web_websocket.py ............................................ [ 94%]
..                                                                       [ 94%]
tests/test_web_websocket_functional.py ........................          [ 95%]
tests/test_websocket_handshake.py ....................                   [ 96%]
tests/test_websocket_parser.py .............................s.s.....     [ 98%]
tests/test_websocket_writer.py ...........                               [ 99%]
tests/test_worker.py .................                                   [100%]

============= 2034 passed, 31 skipped, 4 xfailed in 106.03 seconds =============
/nix/store/zrmbrlv6anh92c0y7fgi4mh5spl7li9p-python3.6-aiohttp-3.0.3
```
