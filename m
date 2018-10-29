From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gevent-websocket: 0.9.3 -> 0.10.1
Date: Mon, 29 Oct 2018 11:30:04 +0000
Message-ID: <49010.c433877191@nixpkgs.nixlore.dev>
In-Reply-To: <49010@nixpkgs.nixlore.dev>
References: <49010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49010#issuecomment-433877191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49010&attempt_id=6ad5cbb6-f2e0-4b5d-af1e-d69fc49a9577)

Attempted: python27Packages.gevent-socketio

Partial log (click to expand)
```
rootdir: /build/gevent-socketio-0.3.6, inifile:
collected 49 items

tests/test_namespace.py ...................                              [ 38%]
tests/test_packet.py ......................                              [ 83%]
tests/test_socket.py ........                                            [100%]

========================== 49 passed in 0.49 seconds ===========================
pytestcachePhase
/nix/store/xyxvgpwcv1pvxmmip5ryakf1zplfs5fk-python2.7-gevent-socketio-0.3.6
```
