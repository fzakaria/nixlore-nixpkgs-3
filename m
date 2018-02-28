From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: 1.9.0 -> 1.9.1
Date: Wed, 28 Feb 2018 03:37:06 +0000
Message-ID: <35989.c369110858@nixpkgs.nixlore.dev>
In-Reply-To: <35989@nixpkgs.nixlore.dev>
References: <35989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35989#issuecomment-369110858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35989&attempt_id=75fff436-63a2-4f7a-9b15-e707c756a381)

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux2 -- Python 2.7.14, pytest-3.4.0, py-1.5.2, pluggy-0.6.0
rootdir: /tmp/nix-build-ranger-1.9.1.drv-0/source, inifile:
collected 5 items

tests/ranger/container/test_bookmarks.py .                               [ 20%]
tests/ranger/container/test_container.py ..                              [ 60%]
tests/ranger/container/test_fsobject.py ..                               [100%]

=========================== 5 passed in 0.07 seconds ===========================
```
