From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Sat, 07 Apr 2018 07:43:17 +0000
Message-ID: <38483.c379445022@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379445022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=1358d10c-9ffd-4b26-bd82-4c9694b75bda)

Attempted: beancount, bonfire, buku, home-assistant, mitmproxy, mkdocs, octoprint, pubs, python

Partial log (click to expand)
```
test/pathod/language/test_base.py ........................[36m                     [0m
test/pathod/language/test_generators.py ...[36m                                    [0m
test/pathod/language/test_http.py .................................[36m            [0m
test/pathod/language/test_http2.py ........................[36m                    [0m
test/pathod/language/test_websockets.py ..........[36m                             [0m
test/pathod/language/test_writer.py ......[36m                                     [0m
test/pathod/protocols/test_http2.py ...........................

[32m[1m================= 1337 passed, 15 deselected in 208.46 seconds =================[0m
[31;1merror:[0m build of '/nix/store/1fh0a0bk67yw4l4icmc05p55ycwxf657-OctoPrint-1.3.6.drv', '/nix/store/7bq6jngcvwhj4v61x7nks3s3j035khji-bonfire-unstable-2017-01-19.drv', '/nix/store/x6zdylkr9wrr9cxgaq0apdww5s70fa6v-homeassistant-0.65.5.drv' failed
```
