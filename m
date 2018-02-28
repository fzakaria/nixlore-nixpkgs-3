From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: 1.9.0 -> 1.9.1
Date: Wed, 28 Feb 2018 16:56:42 +0000
Message-ID: <35989.c369305792@nixpkgs.nixlore.dev>
In-Reply-To: <35989@nixpkgs.nixlore.dev>
References: <35989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35989#issuecomment-369305792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35989&attempt_id=8dbb9a30-1138-4f1b-b0a8-3155a2d621f8)

Partial log (click to expand)
```
platform linux2 -- Python 2.7.14, pytest-3.4.0, py-1.5.2, pluggy-0.6.0
rootdir: /build/source, inifile:
collected 5 items

tests/ranger/container/test_bookmarks.py .                               [ 20%]
tests/ranger/container/test_container.py ..                              [ 60%]
tests/ranger/container/test_fsobject.py ..                               [100%]

=========================== 5 passed in 0.36 seconds ===========================
/nix/store/saswqddpjwbdm02hghvhgmw3mi852fy6-ranger-1.9.1
```
