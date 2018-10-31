From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyzmq: use zeromq4
Date: Wed, 31 Oct 2018 16:01:43 +0000
Message-ID: <49533.c434745080@nixpkgs.nixlore.dev>
In-Reply-To: <49533@nixpkgs.nixlore.dev>
References: <49533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49533#issuecomment-434745080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49533&attempt_id=27baa2fd-39ae-4a96-8038-e538f5ad90cb)

Attempted: python2.pkgs.pyzmq, python3.pkgs.pyzmq

Partial log (click to expand)
```
Task was destroyed but it is pending!
task: <Task pending coro=<AsyncioAuthenticator.__handle_zap() done, defined at /nix/store/x0w0h5yr96jjmv0ac136k9414lmn67zf-python3.6-pyzmq-17.1.2/lib/python3.6/site-packages/zmq/auth/asyncio/__init__.py:25> wait_for=<Future cancelled>>
Task was destroyed but it is pending!
task: <Task pending coro=<AsyncioAuthenticator.__handle_zap() done, defined at /nix/store/x0w0h5yr96jjmv0ac136k9414lmn67zf-python3.6-pyzmq-17.1.2/lib/python3.6/site-packages/zmq/auth/asyncio/__init__.py:25> wait_for=<Future cancelled>>
Task was destroyed but it is pending!
task: <Task pending coro=<AsyncioAuthenticator.__handle_zap() done, defined at /nix/store/x0w0h5yr96jjmv0ac136k9414lmn67zf-python3.6-pyzmq-17.1.2/lib/python3.6/site-packages/zmq/auth/asyncio/__init__.py:25> wait_for=<Future cancelled>>
Task was destroyed but it is pending!
task: <Task pending coro=<AsyncioAuthenticator.__handle_zap() done, defined at /nix/store/x0w0h5yr96jjmv0ac136k9414lmn67zf-python3.6-pyzmq-17.1.2/lib/python3.6/site-packages/zmq/auth/asyncio/__init__.py:25> wait_for=<Future cancelled>>
builder for '/nix/store/zajha7rrg8pkxfgxdra3if9yvy6jjlgk-python3.6-pyzmq-17.1.2.drv' failed with exit code 1
error: build of '/nix/store/zajha7rrg8pkxfgxdra3if9yvy6jjlgk-python3.6-pyzmq-17.1.2.drv' failed
```
