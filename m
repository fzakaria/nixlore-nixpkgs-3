From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gevent-websocket: 0.9.3 -> 0.10.1
Date: Mon, 29 Oct 2018 11:29:08 +0000
Message-ID: <49010.c433876952@nixpkgs.nixlore.dev>
In-Reply-To: <49010@nixpkgs.nixlore.dev>
References: <49010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49010#issuecomment-433876952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49010&attempt_id=c9e81872-1188-4231-ad1c-41b7ffc8e535)

Attempted: python27Packages.gevent-socketio

Partial log (click to expand)
```
rootdir: /private/tmp/nix-build-python2.7-gevent-socketio-0.3.6.drv-0/gevent-socketio-0.3.6, inifile:
collected 49 items

tests/test_namespace.py ...................                              [ 38%]
tests/test_packet.py ......................                              [ 83%]
tests/test_socket.py ........                                            [100%]

========================== 49 passed in 0.19 seconds ===========================
pytestcachePhase
/nix/store/0y7dwcrhh12jdxay20vsivjs63xrx911-python2.7-gevent-socketio-0.3.6
```
