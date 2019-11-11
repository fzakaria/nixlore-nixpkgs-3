From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.websockets: 8.0.2 -> 8.1
Date: Mon, 11 Nov 2019 21:19:23 +0000
Message-ID: <73128.c552620777@nixpkgs.nixlore.dev>
In-Reply-To: <73128@nixpkgs.nixlore.dev>
References: <73128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73128#issuecomment-552620777
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[16 built (7 failed), 32 copied (73.9 MiB), 15.0 MiB DL]
error: build of '/nix/store/xw7zhw57cq60rwcd2sfbf4d75093fn2a-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/73128
2 package are marked as broken and were skipped:
python37Packages.discordpy python38Packages.discordpy

12 package failed to build:
datasette python37Packages.fastapi python37Packages.hbmqtt python37Packages.sentry-sdk python38Packages.datasette python38Packages.entrance python38Packages.entrance-with-router-features python38Packages.fastapi python38Packages.hbmqtt python38Packages.sanic python38Packages.starlette python38Packages.uvicorn

15 package were build:
gdbgui grab-site python37Packages.entrance python37Packages.entrance-with-router-features python37Packages.flask-socketio python37Packages.python-engineio python37Packages.python-socketio python37Packages.sanic python37Packages.starlette python37Packages.uvicorn python37Packages.websockets python38Packages.flask-socketio python38Packages.python-engineio python38Packages.python-socketio python38Packages.websockets
```
failures are broken on master
