From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyzmq: use zeromq4
Date: Wed, 31 Oct 2018 16:01:21 +0000
Message-ID: <49533.c434744929@nixpkgs.nixlore.dev>
In-Reply-To: <49533@nixpkgs.nixlore.dev>
References: <49533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49533#issuecomment-434744929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49533&attempt_id=0585b978-16a9-45a7-a456-f818b4751f26)

Attempted: python2.pkgs.pyzmq, python3.pkgs.pyzmq

Partial log (click to expand)
```
......................                                                   [100%]

============ 203 passed, 23 skipped, 40 deselected in 50.01 seconds ============
Task was destroyed but it is pending!
task: <Task pending coro=<AsyncioAuthenticator.__handle_zap() done, defined at /nix/store/y43g5wzmnvp2i1hf77kdgy40mq54x0z5-python3.6-pyzmq-17.1.2/lib/python3.6/site-packages/zmq/auth/asyncio/__init__.py:25> wait_for=<Future cancelled>>
Task was destroyed but it is pending!
task: <Task pending coro=<AsyncioAuthenticator.__handle_zap() running at /nix/store/y43g5wzmnvp2i1hf77kdgy40mq54x0z5-python3.6-pyzmq-17.1.2/lib/python3.6/site-packages/zmq/auth/asyncio/__init__.py:28> wait_for=<Future cancelled>>
pytestcachePhase
/nix/store/xkgnlpsm52s5v27ih396jkd5nmsjw7nq-python2.7-pyzmq-17.1.2
/nix/store/y43g5wzmnvp2i1hf77kdgy40mq54x0z5-python3.6-pyzmq-17.1.2
```
