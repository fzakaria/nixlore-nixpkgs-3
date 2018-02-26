From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.aiohttp: 3.0.1 -> 3.0.3
Date: Mon, 26 Feb 2018 13:13:50 +0000
Message-ID: <35671.c368500078@nixpkgs.nixlore.dev>
In-Reply-To: <35671@nixpkgs.nixlore.dev>
References: <35671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35671#issuecomment-368500078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35671&attempt_id=168f8e3f-5b61-4b01-99a3-ad2d99d19938)

Partial log (click to expand)
```
tests/test_web_websocket.py ............................................ [ 94%]
..                                                                       [ 94%]
tests/test_web_websocket_functional.py ........................          [ 95%]
tests/test_websocket_handshake.py ....................                   [ 96%]
tests/test_websocket_parser.py .............................s.s.....     [ 98%]
tests/test_websocket_writer.py ...........                               [ 99%]
tests/test_worker.py .................                                   [100%]

============= 2041 passed, 24 skipped, 4 xfailed in 91.41 seconds ==============
/nix/store/qldawm8s46ijasdbd67g3h23ihpr8h36-python3.6-aiohttp-3.0.3
```
