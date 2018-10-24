From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.aiohttp: 3.3.2 -> 3.4.4
Date: Wed, 24 Oct 2018 15:16:15 +0000
Message-ID: <49024.c432701701@nixpkgs.nixlore.dev>
In-Reply-To: <49024@nixpkgs.nixlore.dev>
References: <49024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49024#issuecomment-432701701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49024&attempt_id=d490b198-c275-41db-a664-110729378179)

Attempted: python36Packages.aiohttp

Partial log (click to expand)
```
shrinking /nix/store/jd21az00dr0lzxkrw659xgimyqsbbp13-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/_websocket.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/jd21az00dr0lzxkrw659xgimyqsbbp13-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/_http_writer.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/jd21az00dr0lzxkrw659xgimyqsbbp13-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/_helpers.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/jd21az00dr0lzxkrw659xgimyqsbbp13-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/_http_parser.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/jd21az00dr0lzxkrw659xgimyqsbbp13-python3.6-aiohttp-3.4.4/lib/python3.6/site-packages/aiohttp/_frozenlist.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jd21az00dr0lzxkrw659xgimyqsbbp13-python3.6-aiohttp-3.4.4/lib
patching script interpreter paths in /nix/store/jd21az00dr0lzxkrw659xgimyqsbbp13-python3.6-aiohttp-3.4.4
checking for references to /build in /nix/store/jd21az00dr0lzxkrw659xgimyqsbbp13-python3.6-aiohttp-3.4.4...
/nix/store/jd21az00dr0lzxkrw659xgimyqsbbp13-python3.6-aiohttp-3.4.4
```
