From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autobahn: 18.8.2 -> 18.9.2, txaio: 18.7.1 -> 18.8.1
Date: Mon, 22 Oct 2018 09:46:05 +0000
Message-ID: <48626.c431788736@nixpkgs.nixlore.dev>
In-Reply-To: <48626@nixpkgs.nixlore.dev>
References: <48626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48626#issuecomment-431788736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48626&attempt_id=648def3f-be8f-45d7-a73c-26ef76242efc)

Attempted: pythonPackages.txaio, pythonPackages.autobahn

Partial log (click to expand)
```
........                                                                 [ 84%]
../../nix/store/wirfdhs6ymlhip92vcby7aiixlfk8jmw-python2.7-autobahn-18.9.2/lib/python2.7/site-packages/autobahn/websocket/test/test_websocket.py . [ 84%]
......                                                                   [ 87%]
../../nix/store/wirfdhs6ymlhip92vcby7aiixlfk8jmw-python2.7-autobahn-18.9.2/lib/python2.7/site-packages/autobahn/websocket/test/test_websocket_url.py . [ 87%]
............................                                             [100%]

==================== 197 passed, 33 skipped in 4.83 seconds ====================
pytestcachePhase
/nix/store/jz92g2x7g53adf5w501q6yz43518vyx1-python2.7-txaio-18.8.1
/nix/store/wirfdhs6ymlhip92vcby7aiixlfk8jmw-python2.7-autobahn-18.9.2
```
