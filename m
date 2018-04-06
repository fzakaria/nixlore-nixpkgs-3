From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 06 Apr 2018 14:07:47 +0000
Message-ID: <38483.c379264394@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379264394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=85571acc-9df5-4772-a238-c25baab16a62)

Attempted: beancount, bonfire, buku, home-assistant, mitmproxy, python

Partial log (click to expand)
```
tests/components/test_init.py ................                           [ 72%]
tests/components/test_introduction.py .                                  [ 73%]
tests/components/test_logger.py ....                                     [ 75%]
tests/components/test_script.py .....                                    [ 78%]
tests/components/test_shell_command.py ......                            [ 82%]
tests/components/test_system_log.py ...............                      [ 91%]
tests/components/test_websocket_api.py ..............                    [100%]

========================= 163 passed in 28.28 seconds ==========================
[31;1merror:[0m build of '/nix/store/7bq6jngcvwhj4v61x7nks3s3j035khji-bonfire-unstable-2017-01-19.drv' failed
```
