From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: 1.9.0 -> 1.9.1
Date: Wed, 28 Feb 2018 03:37:09 +0000
Message-ID: <35989.c369110872@nixpkgs.nixlore.dev>
In-Reply-To: <35989@nixpkgs.nixlore.dev>
References: <35989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35989#issuecomment-369110872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35989&attempt_id=0dad98dc-abfe-4f00-9bec-744ccdc6577c)

Partial log (click to expand)
```
platform darwin -- Python 2.7.14, pytest-3.4.0, py-1.5.2, pluggy-0.6.0
rootdir: /private/tmp/nix-build-ranger-1.9.1.drv-0/source, inifile:
collected 5 items

tests/ranger/container/test_bookmarks.py .                               [ 20%]
tests/ranger/container/test_container.py ..                              [ 60%]
tests/ranger/container/test_fsobject.py ..                               [100%]

=========================== 5 passed in 0.07 seconds ===========================
/nix/store/s296ghbg81xk8ghfwfq3h94yig5mk0mr-ranger-1.9.1
```
