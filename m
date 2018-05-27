From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.keyring: 12.0.2 -> 12.2.1
Date: Sun, 27 May 2018 18:05:03 +0000
Message-ID: <41142.c392351527@nixpkgs.nixlore.dev>
In-Reply-To: <41142@nixpkgs.nixlore.dev>
References: <41142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41142#issuecomment-392351527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41142&attempt_id=9c103fd0-1e48-46d5-8e48-dfbe96b562be)

Attempted: python2.pkgs.keyring, python3.pkgs.keyring

Partial log (click to expand)
```
keyring/tests/backends/test_kwallet.py .ssssssssssssssssss               [ 89%]
keyring/util/__init__.py ..                                              [ 91%]
keyring/util/escape.py .                                                 [ 93%]
keyring/util/platform_.py .                                              [ 94%]
keyring/util/properties.py ...                                           [ 97%]
tests/test_packaging.py ..                                               [100%]

==================== 41 passed, 46 skipped in 88.09 seconds ====================
/nix/store/8qmhh4glkclc5bz7a4zc6dg9vp3v3x58-python2.7-keyring-12.2.1
/nix/store/ay6by9y2nis1x8v2jc6bjz80a95sxqn5-python3.6-keyring-12.2.1
```
