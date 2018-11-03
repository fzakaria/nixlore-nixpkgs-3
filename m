From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpbkdf2: init at 0.2
Date: Sat, 03 Nov 2018 14:40:03 +0000
Message-ID: <47988.c435592932@nixpkgs.nixlore.dev>
In-Reply-To: <47988@nixpkgs.nixlore.dev>
References: <47988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47988#issuecomment-435592932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47988&attempt_id=5d75b171-8207-44fc-9867-78f2883cac08)

Attempted: python2.pkgs.fastpbkdf2, python3.pkgs.fastpbkdf2

Partial log (click to expand)
```
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/source, inifile:
collected 7 items

tests/test_fastpbkdf2.py .......                                         [100%]

=========================== 7 passed in 3.53 seconds ===========================
pytestcachePhase
/nix/store/mqwdvxc94sp1kw8f10lx2fai3x0gccwl-python2.7-fastpbkdf2-0.2
/nix/store/c5gqx7812nshqcdniaazxy60qm35p5gn-python3.6-fastpbkdf2-0.2
```
