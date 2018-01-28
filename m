From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: 1.8.1 -> 1.9.0
Date: Sun, 28 Jan 2018 19:43:04 +0000
Message-ID: <34362.r92063361@nixpkgs.nixlore.dev>
In-Reply-To: <34362@nixpkgs.nixlore.dev>
References: <34362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34362#pullrequestreview-92063361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux

Partial log (click to expand)
```
platform linux2 -- Python 2.7.14, pytest-3.3.2, py-1.5.2, pluggy-0.6.0
rootdir: /tmp/nix-build-ranger-v1.9.0.drv-0/source, inifile:
collected 5 items

tests/ranger/container/test_bookmarks.py .                               [ 20%]
tests/ranger/container/test_container.py ..                              [ 60%]
tests/ranger/container/test_fsobject.py ..                               [100%]

=========================== 5 passed in 0.09 seconds ===========================
/nix/store/mzfzgz16fqjxfbcwzca60c1fwikxmbi3-ranger-v1.9.0
```
[Full log](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34362)
