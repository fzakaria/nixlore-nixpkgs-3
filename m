From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.aiohttp: 3.3.2 -> 3.4.4
Date: Wed, 24 Oct 2018 15:16:03 +0000
Message-ID: <49024.c432701636@nixpkgs.nixlore.dev>
In-Reply-To: <49024@nixpkgs.nixlore.dev>
References: <49024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49024#issuecomment-432701636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49024&attempt_id=6e5d9988-1bbc-476b-8529-85161cf33489)

Attempted: python36Packages.aiohttp

Partial log (click to expand)
```
shrinking /nix/store/x1qqxb9smsrs3bqvw6barl9zc9dyxfxg-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/_frozenlist.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/x1qqxb9smsrs3bqvw6barl9zc9dyxfxg-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/_helpers.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/x1qqxb9smsrs3bqvw6barl9zc9dyxfxg-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/_http_parser.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/x1qqxb9smsrs3bqvw6barl9zc9dyxfxg-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/_http_writer.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/x1qqxb9smsrs3bqvw6barl9zc9dyxfxg-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/_websocket.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x1qqxb9smsrs3bqvw6barl9zc9dyxfxg-python3.6-aiohttp-3.4.4/lib
patching script interpreter paths in /nix/store/x1qqxb9smsrs3bqvw6barl9zc9dyxfxg-python3.6-aiohttp-3.4.4
checking for references to /build in /nix/store/x1qqxb9smsrs3bqvw6barl9zc9dyxfxg-python3.6-aiohttp-3.4.4...
/nix/store/x1qqxb9smsrs3bqvw6barl9zc9dyxfxg-python3.6-aiohttp-3.4.4
```
