From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyzmq: use zeromq4
Date: Wed, 31 Oct 2018 16:30:01 +0000
Message-ID: <49533.c434755604@nixpkgs.nixlore.dev>
In-Reply-To: <49533@nixpkgs.nixlore.dev>
References: <49533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49533#issuecomment-434755604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49533&attempt_id=b0c25ad4-3950-4fcc-8bb9-50d3fa664114)

Attempted: python3.pkgs.pyzmq

Partial log (click to expand)
```
../../../../nix/store/x0w0h5yr96jjmv0ac136k9414lmn67zf-python3.6-pyzmq-17.1.2/lib/python3.6/site-packages/zmq/tests/asyncio/test_asyncio.py . [ 90%]
......................                                                   [100%]

============ 203 passed, 23 skipped, 40 deselected in 50.54 seconds ============
Task was destroyed but it is pending!
task: <Task pending coro=<AsyncioAuthenticator.__handle_zap() done, defined at /nix/store/x0w0h5yr96jjmv0ac136k9414lmn67zf-python3.6-pyzmq-17.1.2/lib/python3.6/site-packages/zmq/auth/asyncio/__init__.py:25> wait_for=<Future cancelled>>
Task was destroyed but it is pending!
task: <Task pending coro=<AsyncioAuthenticator.__handle_zap() running at /nix/store/x0w0h5yr96jjmv0ac136k9414lmn67zf-python3.6-pyzmq-17.1.2/lib/python3.6/site-packages/zmq/auth/asyncio/__init__.py:28> wait_for=<Future cancelled>>
pytestcachePhase
/nix/store/x0w0h5yr96jjmv0ac136k9414lmn67zf-python3.6-pyzmq-17.1.2
```
