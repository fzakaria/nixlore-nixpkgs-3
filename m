From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_python3Packages.{websockets,_uvicorn,python-eng?= =?utf-8?q?ineio}:_bump_an=E2=80=A6?=
Date: Tue, 17 Sep 2019 16:01:21 +0000
Message-ID: <68939.c532286907@nixpkgs.nixlore.dev>
In-Reply-To: <68939@nixpkgs.nixlore.dev>
References: <68939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68939#issuecomment-532286907
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree regarding reordering, but leave it to your discretion.

Also, is Nixpkgs moving to `fetchFromGitHub` rather than `fetchPypi` in general?

Result of `nix-review` [1](https://github.com/Mic92/nix-review) on Ubuntu using `x86_64`.

  12 packages were built:
- datasette (python37Packages.datasette)
  - gdbgui (python37Packages.datasette)
  - grab-site (python37Packages.datasette)
  - python37Packages.fastapi (python37Packages.datasette)
  - python37Packages.flask-socketio (python37Packages.datasette)
  - python37Packages.hbmqtt (python37Packages.datasette)
  - python37Packages.python-engineio (python37Packages.datasette)
  - python37Packages.python-socketio (python37Packages.datasette)
  - python37Packages.sanic (python37Packages.datasette)
  - python37Packages.starlette (python37Packages.datasette)
  - python37Packages.uvicorn (python37Packages.datasette)
  - python37Packages.websockets (python37Packages.datasette)
