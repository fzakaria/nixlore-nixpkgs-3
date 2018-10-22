From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autobahn: 18.8.2 -> 18.9.2, txaio: 18.7.1 -> 18.8.1
Date: Mon, 22 Oct 2018 09:50:24 +0000
Message-ID: <48626.c431789638@nixpkgs.nixlore.dev>
In-Reply-To: <48626@nixpkgs.nixlore.dev>
References: <48626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48626#issuecomment-431789638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48626&attempt_id=c86f4ae4-c8b4-44b7-9651-b6a1fb594684)

Attempted: pythonPackages.txaio, pythonPackages.autobahn

Partial log (click to expand)
```
........                                                                 [ 84%]
../../../../nix/store/g2wwn5602xgzby9mpjw43x0ygipigkr5-python2.7-autobahn-18.9.2/lib/python2.7/site-packages/autobahn/websocket/test/test_websocket.py . [ 84%]
......                                                                   [ 87%]
../../../../nix/store/g2wwn5602xgzby9mpjw43x0ygipigkr5-python2.7-autobahn-18.9.2/lib/python2.7/site-packages/autobahn/websocket/test/test_websocket_url.py . [ 87%]
............................                                             [100%]

==================== 197 passed, 33 skipped in 1.50 seconds ====================
pytestcachePhase
/nix/store/26c31bk1hp127i7dv9adj7j908qy87c0-python2.7-txaio-18.8.1
/nix/store/g2wwn5602xgzby9mpjw43x0ygipigkr5-python2.7-autobahn-18.9.2
```
