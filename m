From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autobahn: 18.8.2 -> 18.9.2, txaio: 18.7.1 -> 18.8.1
Date: Mon, 22 Oct 2018 09:45:14 +0000
Message-ID: <48626.c431788539@nixpkgs.nixlore.dev>
In-Reply-To: <48626@nixpkgs.nixlore.dev>
References: <48626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48626#issuecomment-431788539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48626&attempt_id=c3c98304-8e81-4f53-abc6-f0ef335f2fe8)

Attempted: pythonPackages.txaio, pythonPackages.autobahn

Partial log (click to expand)
```
........                                                                 [ 84%]
../../nix/store/75vkp4zc5qap2cwl21k72h61yb6dkm6b-python2.7-autobahn-18.9.2/lib/python2.7/site-packages/autobahn/websocket/test/test_websocket.py . [ 84%]
......                                                                   [ 87%]
../../nix/store/75vkp4zc5qap2cwl21k72h61yb6dkm6b-python2.7-autobahn-18.9.2/lib/python2.7/site-packages/autobahn/websocket/test/test_websocket_url.py . [ 87%]
............................                                             [100%]

==================== 197 passed, 33 skipped in 2.67 seconds ====================
pytestcachePhase
/nix/store/gsn019xqsqq6hbg798z89i5bgqxh12qn-python2.7-txaio-18.8.1
/nix/store/75vkp4zc5qap2cwl21k72h61yb6dkm6b-python2.7-autobahn-18.9.2
```
