From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyzmq: use zeromq4
Date: Wed, 31 Oct 2018 16:30:27 +0000
Message-ID: <49533.c434755793@nixpkgs.nixlore.dev>
In-Reply-To: <49533@nixpkgs.nixlore.dev>
References: <49533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49533#issuecomment-434755793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49533&attempt_id=c248523c-8575-44af-a813-365203a76b2f)

Attempted: python3.pkgs.pyzmq

Partial log (click to expand)
```
../../nix/store/99wal8qm0w5f22lx8hy6ssrd4a9cdadj-python3.6-pyzmq-17.1.2/lib/python3.6/site-packages/zmq/tests/asyncio/test_asyncio.py . [ 90%]
......................                                                   [100%]

============ 203 passed, 23 skipped, 40 deselected in 48.44 seconds ============
Task was destroyed but it is pending!
task: <Task pending coro=<AsyncioAuthenticator.__handle_zap() done, defined at /nix/store/99wal8qm0w5f22lx8hy6ssrd4a9cdadj-python3.6-pyzmq-17.1.2/lib/python3.6/site-packages/zmq/auth/asyncio/__init__.py:25> wait_for=<Future cancelled>>
Task was destroyed but it is pending!
task: <Task pending coro=<AsyncioAuthenticator.__handle_zap() running at /nix/store/99wal8qm0w5f22lx8hy6ssrd4a9cdadj-python3.6-pyzmq-17.1.2/lib/python3.6/site-packages/zmq/auth/asyncio/__init__.py:28> wait_for=<Future cancelled>>
pytestcachePhase
/nix/store/99wal8qm0w5f22lx8hy6ssrd4a9cdadj-python3.6-pyzmq-17.1.2
```
